import 'dart:convert';
import 'dart:async';
import 'dart:developer' show log;
import 'dart:io';
import 'dart:typed_data';

import 'package:fjelia_data/sync_debug.dart';
import 'package:fjelia_core/services/sync/sync_tables.dart';
import 'package:fjelia_data/messages.dart';
import 'package:fjelia_sync/fjelia_sync.dart';
import 'package:fjelia_views/fjelia_views.dart' as views;
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/polar_push_service.dart' show polarPushChannel;
import 'database_provider.dart';
import 'hrv_reminder_provider.dart' show localNotificationGatewayProvider;
import '../services/notifications/local_notification_gateway.dart'
    show NotificationPermission;
import 'nearby_sync_provider.dart' show NearbySyncNotifier, secureSecrets;
import 'computer_changes.dart';
import 'relay_own_devices_provider.dart';

/// Messages with the coach (and the coach's groups): this phone's person,
/// introduced to the computer at each nearby sync, and the messages that go
/// through the relay, encrypted for each device in the thread.
class MessagesState {
  const MessagesState({
    this.unread = 0,
    this.hasCoach = false,
    this.relayProblem,
    this.version = 0,
  });

  final int unread;

  /// Whether there is anyone to write to yet: a coach, athletes, a group.
  final bool hasCoach;
  final String? relayProblem;

  /// Grows with every change, for screens to read again.
  final int version;
}

/// Why an invitation cannot be answered.
enum InviteProblem { notInvite, ownInvite, coachUnknown, unreachable }

/// An invitation read and its coach found: what the consent screen shows.
class InviteToAnswer {
  const InviteToAnswer(this.invite, this.coachList, this.code);
  final LinkInvite invite;
  final Map<String, dynamic> coachList;

  /// The six-digit code the coach's screen shows too.
  final String code;
}

/// A coach of this athlete, with the link when one holds or held.
class CoachRow {
  const CoachRow(this.coach, this.link, {this.lastSent});
  final MessagePerson coach;

  /// Null while the coach has not accepted yet.
  final CoachLink? link;

  /// When this phone last sent the coach what it shares.
  final DateTime? lastSent;

  /// When the athlete last changed what the coach sees; null while the
  /// agreement's sharing holds.
  DateTime? get sharingChanged => switch (link?.sharing?['sharing']) {
    final Map r => DateTime.tryParse('${r['at']}')?.toLocal(),
    _ => null,
  };
}

class MessagesNotifier extends Notifier<MessagesState>
    with WidgetsBindingObserver {
  PersonIdentity? _me;
  String _name = '';
  Timer? _timer;
  bool _running = false;

  /// The relay; tests point it at a closed port, or answer for it.
  @visibleForTesting
  static Uri relayBase = RelayClient.defaultBase;
  @visibleForTesting
  static RelayTransport? relayTransport;
  final _relay = RelayClient(relayBase, transport: relayTransport);

  @override
  MessagesState build() {
    WidgetsBinding.instance.addObserver(this);
    // Receiving is the listening loop's while the app is in front; the
    // timer only sends what waits (training data) now and then.
    // Not in the background: there the relay's silent push wakes the app,
    // and the app may be kept running all day (the strap's windows).
    _timer = Timer.periodic(const Duration(minutes: 2), (_) {
      if ((WidgetsBinding.instance.lifecycleState ??
              AppLifecycleState.resumed) ==
          AppLifecycleState.resumed) {
        unawaited(relay());
      }
    });
    ref.onDispose(() {
      _disposed = true;
      _timer?.cancel();
      _stopListening();
      WidgetsBinding.instance.removeObserver(this);
    });
    unawaited(_open().then((_) => relay()).then((_) => _listen()));
    return const MessagesState();
  }

  @override
  // `state` here is the app's, not this notifier's.
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        unawaited(relay().then((_) => _listen()));
      case AppLifecycleState.paused || AppLifecycleState.detached:
        // In the background the relay's silent push wakes the phone.
        _stopListening();
      default:
    }
  }

  /// While the app is in front, a fetch always waits at the relay (HTTP
  /// long-polling): a message shows within a moment, and nothing is sent or
  /// uploaded for it. After a failure it tries again in half a minute.
  var _listening = false;
  Timer? _retry;
  Completer<void>? _resting;

  void _stopListening() {
    _listening = false;
    _retry?.cancel();
    if (_resting case final r? when !r.isCompleted) r.complete();
    _resting = null;
  }

  /// Set when the provider goes: a relay or listen still under way stops
  /// there instead of reading the closed container.
  bool _disposed = false;

  Future<void> _listen() async {
    if (_listening || _disposed) return;
    _listening = true;
    while (_listening) {
      String? problem;
      var taken = 0;
      try {
        final me = await _open();
        final db = ref.read(databaseProvider);
        taken = await MessageRelay(
          db,
          me,
          _relay,
          secureSecrets,
          links: _book,
          changes: ChangeRelay(
            me: me,
            book: _book,
            databaseOf: (athlete) => athlete == me.personId ? db : null,
            // What the own computer changed: as after a nearby sync.
            onOwnTaken: (origin, after) =>
                followComputerChanges(ref, origin, afterSeq: after),
          ),
        ).listen(wait: _longPollWait);
      } on Object catch (e) {
        problem = '$e';
        log('[Messages] listen: $e');
        syncDebugLog('[Relay] listen failed: $e');
      }
      if (!_listening) return;
      // What arrived may ask for data (the own computer saying how far it
      // has it, a coach asking for recordings): it goes now.
      if (taken > 0) unawaited(relay(data: true));
      if (taken > 0 || state.relayProblem != problem) {
        await _refresh();
        state = MessagesState(
          unread: state.unread,
          hasCoach: state.hasCoach,
          relayProblem: problem,
          version: state.version + 1,
        );
      }
      if (problem != null) {
        final resting = _resting = Completer<void>();
        _retry = Timer(const Duration(seconds: 30), () {
          if (!resting.isCompleted) resting.complete();
        });
        await resting.future;
      }
    }
  }

  Future<PersonIdentity>? _opening;

  /// This phone's person, made once: callers at the same moment wait for
  /// the same one.
  Future<PersonIdentity> _open() => _opening ??= _make().whenComplete(() {
    if (_me == null) _opening = null; // failed: try again next time
  });

  Future<PersonIdentity> _make() async {
    final db = ref.read(databaseProvider);
    await db.installMessages();
    final me =
        await PersonIdentity.load(secureSecrets) ??
        (await PersonIdentity.create(
          secureSecrets,
          deviceName: await NearbySyncNotifier.deviceName(),
          platform: Platform.operatingSystem,
        )).identity;
    _me = me;
    final self = await db.self();
    _name = self?.name ?? _defaultName(await NearbySyncNotifier.deviceName());
    if (self?.person != me.personId) {
      await db.savePerson(
        MessagePerson(person: me.personId, name: _name, role: PersonRole.self),
      );
    }
    return me;
  }

  /// "Alex's iPhone" → "Alex".
  static String _defaultName(String device) {
    final m = RegExp(r"^(.+?)(’|')s\s").firstMatch(device);
    return m?.group(1) ?? device;
  }

  String get name => _name;

  /// Once this phone's person exists (made at the first start).
  Future<void> ready() => _open();

  Future<void> rename(String name) async {
    final n = name.trim();
    final me = _me;
    if (n.isEmpty || n.length > 80 || me == null) return;
    // Unchanged: nothing to send to anyone.
    final self = await ref.read(databaseProvider).self();
    if (n == _name && self?.profileVersion != 0) return;
    _name = n;
    // Signed, so the coach and this person's other devices take it.
    await _book.publishProfile(name: n, photo: self?.photo);
    changed();
  }

  /// For the nearby sync client.
  Future<PersonSide> side() async {
    await _open();
    return PersonSide(
      db: ref.read(databaseProvider),
      store: secureSecrets,
      identity: () => _me,
      name: () => _name,
      onChanged: (i) => _me = i,
    );
  }

  String? get personId => _me?.personId;

  LinkBook get _book => LinkBook(ref.read(databaseProvider), () => _me);

  /// This athlete's coaches, with what each link shares.
  Future<List<CoachRow>> coachRows() async {
    await _open();
    final links = await _book.links();
    final db = ref.read(databaseProvider);
    return [
      for (final c in await db.people(role: PersonRole.coach))
        // Ending coaching marks the link inactive; the person record may
        // remain for history, but an ended coach must not stay in Meine
        // Coaches. Keep `null` only while an invitation is still waiting.
        if (!links.any((l) => l.coach == c.person && !l.active))
          CoachRow(
            c,
            links.where((l) => l.coach == c.person && l.active).firstOrNull,
            lastSent: (await db.relayTimes(c.person)).sent,
          ),
    ];
  }

  /// The coach whose code is [typed], checked against their key; null
  /// when no coach has it.
  Future<CoachListing?> coachByCode(String typed) => _relay.coachByCode(typed);

  final _listingPhotos = <String, Future<Uint8List?>>{};

  /// [listing]'s photo, loaded once and only when shown; checked against
  /// the hash the coach signed.
  Future<Uint8List?> coachPhoto(CoachListing listing) {
    final want = listing.photoSha256;
    if (want == null) return Future.value();
    return _listingPhotos[listing.person] ??= _relay
        .listingPhoto(listing.person)
        .then(
          (p) => p != null && CoachListing.photoHash(p) == want ? p : null,
          onError: (Object _) => null,
        );
  }

  /// Reports [person]'s profile for someone at Fjelia to look at.
  Future<void> reportCoach(String person, String reason) =>
      _relay.reportListing(person, reason);

  /// The invitation in [text], with the coach's devices from the relay.
  Future<(InviteToAnswer?, InviteProblem?)> readInvite(String text) async {
    final invite = LinkInvite.parse(text);
    if (invite == null) return (null, InviteProblem.notInvite);
    final me = await _open();
    if (invite.coach == me.personId) return (null, InviteProblem.ownInvite);
    try {
      final list = await _relay.list(invite.coach);
      if (list == null) return (null, InviteProblem.coachUnknown);
      return (InviteToAnswer(invite, list, invite.code(me.personId)), null);
    } on Object catch (e) {
      log('[Messages] invitation: $e');
      return (null, InviteProblem.unreachable);
    }
  }

  /// Answers [answer] sharing [scopes]; it goes to the coach now. False
  /// when the coach's list does not fit the invitation.
  Future<bool> answerInvite(
    InviteToAnswer answer,
    Set<SyncCategory> scopes,
  ) async {
    await _open();
    final code = await _book.answer(
      answer.invite,
      answer.coachList,
      name: _name,
      scopes: scopes,
    );
    if (code != null) await _markAsked(answer.invite.coach);
    changed();
    return code != null;
  }

  /// The comments on the session or activity [id].
  Future<List<views.Comment>> comments(String id) async {
    await _open();
    return views.loadComments(ref.read(databaseProvider), id);
  }

  /// [text] about [about] to each coach this athlete is linked with; false
  /// when there is none.
  Future<bool> comment(views.ThreadAbout about, String text) async {
    final rows = await coachRows();
    final db = ref.read(databaseProvider);
    var sent = false;
    for (final r in rows) {
      if (r.link?.active != true) continue;
      await views.sendComment(db, r.coach, about, text);
      sent = true;
    }
    if (sent) changed();
    return sent;
  }

  /// From now on [link] shares [scopes]; [ai]: whether FjeliaAI may analyse
  /// it for the coach (null keeps the answer).
  Future<void> share(
    CoachLink link,
    Set<SyncCategory> scopes, {
    bool? ai,
    Set<SyncCategory>? writes,
  }) async {
    await _open();
    await _book.changeSharing(link.id, scopes, ai: ai, writes: writes);
    changed();
  }

  /// Ends coaching with [link]'s coach; [forget] asks them to delete this
  /// athlete's data (their Fjelia does it when the end arrives).
  Future<void> endCoaching(CoachLink link, {bool forget = false}) async {
    await _open();
    await _book.endLink(link.id, forget: forget);
    changed();
  }

  // What the screens read and do; they never touch the database.

  /// A new recovery code, to show once; the previous one stops working.
  /// Null when Fjelia's server cannot be reached.
  static const _recoveryKey = 'fjelia.identity.recovery_made';

  /// Whether this person made a recovery code on this phone.
  Future<bool> hasRecoveryCode() async =>
      await secureSecrets.read(_recoveryKey) != null;

  Future<String?> newRecoveryCode() async {
    try {
      final code = await makeRecoveryCode(await _open(), _relay, secureSecrets);
      await secureSecrets.write(_recoveryKey, '1');
      state = MessagesState(
        unread: state.unread,
        hasCoach: state.hasCoach,
        relayProblem: state.relayProblem,
        version: state.version + 1,
      );
      return code;
    } on Object catch (e) {
      log('[Messages] recovery code: $e');
      return null;
    }
  }

  /// This phone continues as the person of [code]. Null when it worked.
  Future<RestoreProblem?> restore(String code) async {
    final db = ref.read(databaseProvider);
    try {
      final r = await restoreWithCode(
        code,
        relay: _relay,
        store: secureSecrets,
        deviceName: await NearbySyncNotifier.deviceName(),
        platform: Platform.operatingSystem,
      );
      final me = r.identity;
      if (me == null) return r.problem;
      await db.becomeSelf(me.personId, _name);
      _me = me;
      _opening = Future.value(me);
      changed();
      return null;
    } on Object catch (e) {
      log('[Messages] restore: $e');
      return RestoreProblem.unreachable;
    }
  }

  Future<List<views.ThreadRow>> threads({bool archived = false}) async {
    await _open();
    return views.loadThreads(ref.read(databaseProvider), archived: archived);
  }

  /// Move a chat to local Archive (hidden from main list; restorable).
  Future<void> archiveChat(String thread, {bool archived = true}) async {
    await _open();
    await ref.read(databaseProvider).setChatArchived(thread, archived);
    changed();
  }

  /// Delete local chat + events. Not coaching-end relay; not removing person.
  Future<void> deleteChat(String thread) async {
    await _open();
    await ref.read(databaseProvider).deleteChat(thread);
    changed();
  }

  Future<List<MessagePerson>> coaches() async {
    await _open();
    return ref.read(databaseProvider).people(role: PersonRole.coach);
  }

  /// Everyone this person can write to directly: their coaches and, when
  /// they coach, their athletes.
  static const _askedKey = 'fjelia.coaching.asked';

  /// Coaches this phone sent a request to.
  Future<Set<String>> _asked() async {
    final raw = await secureSecrets.read(_askedKey);
    return raw == null ? <String>{} : {...(jsonDecode(raw) as List).cast()};
  }

  Future<void> _markAsked(String coach) async =>
      secureSecrets.write(_askedKey, jsonEncode([...await _asked(), coach]));

  /// Coaches and athletes to write to; not a coach who was asked and has
  /// not said yes yet (what one writes would not reach them).
  /// The people this person can write to now: coaches and athletes of a
  /// link that holds. Once coaching ended, the chat stays (to read, archive
  /// or delete), but nobody is offered to write to.
  Future<List<MessagePerson>> contacts() async {
    final me = await _open();
    final linked = {
      for (final l in await _book.links())
        if (l.active) l.other(me.personId),
    };
    return [
      for (final p in await ref.read(databaseProvider).people())
        if ((p.role == PersonRole.coach || p.role == PersonRole.athlete) &&
            p.person != me.personId &&
            linked.contains(p.person))
          p,
    ];
  }

  /// Coaches this athlete asked who have not said yes yet.
  Future<List<MessagePerson>> waitingCoaches() async {
    final asked = await _asked();
    return [
      for (final r in await coachRows())
        if (r.link == null && asked.contains(r.coach.person)) r.coach,
    ];
  }

  /// Asks [listing]'s coach to coach this athlete, sharing [scopes], with
  /// [note]: their standing invitation, answered without a code (that is
  /// for invitations handed over in person). Null when it went out.
  Future<InviteProblem?> askCoach(
    CoachListing listing,
    Set<SyncCategory> scopes, {
    String note = '',
  }) async {
    final (answer, problem) = await readInvite(
      listing.invite.toUri().toString(),
    );
    if (answer == null) return problem;
    final code = await _book.answer(
      answer.invite,
      answer.coachList,
      name: _name,
      scopes: scopes,
      note: note,
    );
    if (code != null) await _markAsked(listing.person);
    changed();
    return code == null ? InviteProblem.coachUnknown : null;
  }

  /// Everyone known here by person id, this person too: names as this
  /// person knows them, photos.
  Future<Map<String, MessagePerson>> people() async {
    await _open();
    return {
      for (final p in await ref.read(databaseProvider).people()) p.person: p,
    };
  }

  /// This person's photo, as coaches and athletes see it; null for none.
  Future<Uint8List?> photo() async {
    await _open();
    return (await ref.read(databaseProvider).self())?.photo;
  }

  /// [photo] (small already, see [maxProfilePhotoBytes]) or none from now
  /// on; it goes to the coach signed, with the name.
  Future<void> setPhoto(Uint8List? photo) async {
    await _open();
    // Unchanged: nothing to send to anyone.
    final current = (await ref.read(databaseProvider).self())?.photo;
    if (current == null && photo == null) return;
    if (current != null && photo != null && listEquals(current, photo)) return;
    await _book.publishProfile(name: _name, photo: photo);
    changed();
  }

  /// The thread's events; opening it marks it read.
  Future<List<StoredEvent>> openThread(String thread) async {
    await _open();
    final events = await views.openThread(ref.read(databaseProvider), thread);
    // Read now: the badge changes, the screens need not load again.
    unawaited(_refresh(bump: false));
    return events;
  }

  Future<String> startDirect(MessagePerson coach) async {
    await _open();
    return views.startDirect(ref.read(databaseProvider), coach);
  }

  Future<void> send(String thread, String text) async {
    unawaited(_askToNotify());
    await _open();
    await views.sendText(ref.read(databaseProvider), thread, text);
    changed();
  }

  /// [bytes] (a JPEG, made small) to [thread], with [text] or without.
  Future<void> sendPhoto(
    String thread,
    Uint8List bytes, {
    String text = '',
  }) async {
    unawaited(_askToNotify());
    await _open();
    await views.sendPhoto(
      ref.read(databaseProvider),
      thread,
      views.ThreadPhoto(bytes: bytes, type: 'image/jpeg'),
      text: text,
    );
    changed();
  }

  Future<void> leave(String thread) async {
    await _open();
    await views.leaveGroup(ref.read(databaseProvider), thread);
    changed();
  }

  /// Something changed (a sync, a message written): show it, and send.
  void changed() {
    _pending = true; // not lost if a relay is already in flight
    unawaited(_refresh());
    unawaited(relay());
  }

  Future<void> _refresh({bool bump = true}) async {
    if (_disposed) return;
    final db = ref.read(databaseProvider);
    await db.installMessages();
    final threads = await db.threads();
    final people = await db.people();
    if (_disposed) return;
    state = MessagesState(
      unread: threads.fold(0, (n, t) => n + t.unread),
      // A coach, or athletes for someone who coaches from the phone.
      hasCoach:
          threads.isNotEmpty ||
          people.any(
            (p) => p.role == PersonRole.coach || p.role == PersonRole.athlete,
          ),
      relayProblem: state.relayProblem,
      version: bump ? state.version + 1 : state.version,
    );
    unawaited(_showBadge(state.unread));
  }

  int? _badge;

  /// The unread count on the app icon (iOS): the relay cannot count what it
  /// cannot read, so the phone sets it, also when a push woke it. At zero
  /// the "new message" notifications leave Notification Center too.
  Future<void> _showBadge(int unread) async {
    if (!Platform.isIOS || unread == _badge) return;
    _badge = unread;
    try {
      await polarPushChannel.invokeMethod<void>('badge', unread);
      // The relay counts on from it for pushes while the app sleeps.
      if (_wake case (final token, final environment)) {
        await _relay.registerWake(
          token,
          environment: environment,
          unread: unread,
        );
      }
    } on Object catch (e) {
      log('[Messages] badge: $e');
    }
  }

  /// The token and environment registered with the relay, once known.
  (String, String)? _wake;

  static const _wakeKey = 'fjelia.identity.relay_wake';

  /// Asks the relay for a silent push when something waits for this phone,
  /// once per token and environment (iOS only, where Fjelia otherwise
  /// sleeps). Never throws.
  /// The first message this person writes is the moment to ask whether
  /// Fjelia may say when an answer came (the relay's "new message" push).
  /// Asked once: after a no, iOS does not ask again.
  Future<void> _askToNotify() async {
    try {
      final gateway = ref.read(localNotificationGatewayProvider);
      if (await gateway.permission() == NotificationPermission.notDetermined) {
        await gateway.requestPermission();
      }
    } on Object catch (e) {
      log('[Messages] notification permission: $e');
    }
  }

  Future<void> _registerWake() async {
    if (!Platform.isIOS) return;
    try {
      final token = await polarPushChannel.invokeMethod<String>('register');
      final environment =
          await polarPushChannel.invokeMethod<String>('environment') ??
          'production';
      if (token == null) return;
      _wake = (token, environment);
      final registered = '$token/$environment';
      if (await secureSecrets.read(_wakeKey) == registered) return;
      await _relay.registerWake(token, environment: environment);
      await secureSecrets.write(_wakeKey, registered);
    } on Object catch (e) {
      log('[Messages] wake: $e');
    }
  }

  /// HTTP long-polling hold for relay receive; periodic relay is only a
  /// fallback, not primary. Shared core; no app-local copy.
  static const _longPollWait = Duration(seconds: 25);

  bool _pending = false;

  /// Training data to coaches waits for this: set after a sync and on a
  /// pull to refresh, not on every message, so the relay stays light.
  bool _dataWaiting = true;

  /// Sends what waits and takes what arrived. One at a time; if anything
  /// changed while a relay was in flight, run once more (`_pending`) instead
  /// of dropping it; receive uses HTTP long-polling ([_longPollWait]).
  /// [data]: also the training data for coaches (after a sync).
  Future<void> relay({bool data = false}) async {
    if (_disposed) return;
    if (data) _dataWaiting = true;
    if (_running) {
      _pending = true;
      return;
    }
    _running = true;
    String? problem;
    try {
      final me = await _open();
      final db = ref.read(databaseProvider);
      do {
        _pending = false;
        problem = null;
        final data = _dataWaiting;
        _dataWaiting = false;
        try {
          await MessageRelay(
            db,
            me,
            _relay,
            secureSecrets,
            links: _book,
            // This athlete's training to their coaches, plan changes back,
            // and to their own computer when it is not nearby.
            changes: ChangeRelay(
              me: me,
              book: _book,
              databaseOf: (athlete) => athlete == me.personId ? db : null,
              ownDevices: await relayOwnDevices(),
              onOwnTaken: (origin, after) =>
                  followComputerChanges(ref, origin, afterSeq: after),
              // How far syncing with the own computer got, for Settings.
              onOwnSent: ref.read(relayOwnProgressProvider.notifier).sending,
            ),
            // Sending only while listening: what arrives is the loop's, and
            // a message written now goes out now.
          ).run(receive: !_listening, data: data);
          unawaited(ref.read(relayOwnProgressProvider.notifier).done());
          unawaited(_registerWake());
        } on Object catch (e) {
          if (data) _dataWaiting = true;
          // What went before the relay was lost still went.
          unawaited(ref.read(relayOwnProgressProvider.notifier).done());
          problem = '$e';
          log('[Messages] relay: $e');
          syncDebugLog('[Relay] relay failed: $e');
        }
      } while (_pending && problem == null && !_disposed);
    } on Object catch (e) {
      problem = '$e';
      log('[Messages] relay: $e');
      syncDebugLog('[Relay] relay failed: $e');
    } finally {
      _running = false;
    }
    if (_disposed) return;
    await _refresh();
    if (_disposed) return;
    if (state.relayProblem != problem) {
      state = MessagesState(
        unread: state.unread,
        hasCoach: state.hasCoach,
        relayProblem: problem,
        version: state.version + 1,
      );
    }
  }
}

/// Bumped by a tap on a "new message" push: the home screen shows the Coach
/// tab.
final openMessagesProvider = StateProvider<int>((ref) => 0);

/// Bumped by a tap on a "your coach changed your plan" push: the home
/// screen shows the Plan tab.
final openPlanProvider = StateProvider<int>((ref) => 0);

final messagesProvider = NotifierProvider<MessagesNotifier, MessagesState>(
  MessagesNotifier.new,
);
