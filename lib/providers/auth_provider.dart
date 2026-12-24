import 'dart:async';

import 'package:fjelia_core/utils/log.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:fjelia_service/fjelia_service.dart';
import 'package:fjelia_service_api/fjelia_service_api.dart';

import '../api/garmin_client.dart';
import '../api/renpho_client.dart';
import '../services/oauth_token_store.dart';
import 'hilo_archive_provider.dart';

final aktiiaClientProvider = Provider<AktiiaClient>(
  (ref) => createAktiiaClient(
    onMeasurements: (owner, results) =>
        ref.read(hiloArchiveProvider).captureResults(owner, results),
  ),
);
final garminClientProvider = Provider<GarminClient>((ref) => GarminClient());
final renphoClientProvider = Provider<RenphoClient>((ref) => RenphoClient());

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(
    ref.watch(aktiiaClientProvider),
    ref.watch(garminClientProvider),
    ref.watch(renphoClientProvider),
  );
});

enum LoginStatus { loading, loggedIn, needsOnboarding }

class AuthState {
  const AuthState({
    this.aktiiaConnected = false,
    this.garminConnected = false,
    this.renphoConnected = false,
    this.aktiiaEmail,
    this.garminEmail,
    this.renphoEmail,
    this.status = LoginStatus.loading,
    this.unreadable = false,
  });

  final bool aktiiaConnected;
  final bool garminConnected;
  final bool renphoConnected;
  final String? aktiiaEmail;
  final String? garminEmail;
  final String? renphoEmail;
  final LoginStatus status;

  /// The keychain refused the logins (the phone is locked): still loading,
  /// and no reason to show setup.
  final bool unreadable;

  AuthState copyWith({
    bool? aktiiaConnected,
    String? aktiiaEmail,
    bool? garminConnected,
    String? garminEmail,
    bool? renphoConnected,
    String? renphoEmail,
    LoginStatus? status,
    bool? unreadable,
  }) => AuthState(
    aktiiaConnected: aktiiaConnected ?? this.aktiiaConnected,
    aktiiaEmail: aktiiaEmail ?? this.aktiiaEmail,
    garminConnected: garminConnected ?? this.garminConnected,
    garminEmail: garminEmail ?? this.garminEmail,
    renphoConnected: renphoConnected ?? this.renphoConnected,
    renphoEmail: renphoEmail ?? this.renphoEmail,
    status: status ?? this.status,
    unreadable: unreadable ?? this.unreadable,
  );
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier(
    this._aktiia,
    this._garmin,
    this._renpho, {
    this._inFront = _appInFront,
    this._retryAfter = const Duration(seconds: 1),
  }) : super(const AuthState()) {
    unawaited(recheck());
  }

  final bool Function() _inFront;
  final Duration _retryAfter;

  static bool _appInFront() =>
      WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;

  final AktiiaClient _aktiia;
  final GarminClient _garmin;
  final RenphoClient _renpho;

  static const _storage = FlutterSecureStorage();

  /// Setup was finished once, also without an account (Bluetooth devices,
  /// imports): the app then opens on Home, not in setup, at every start.
  static const _setupDoneKey = 'setup_finished_v1';
  bool _setupDone = false;

  bool _checking = false;

  /// Reads the logins unless that is done. Started by iOS with the phone
  /// locked, the keychain refuses: it is read again when the app comes to
  /// the front, there a few times, before setup is shown.
  Future<void> recheck() async {
    if (_checking || state.status != LoginStatus.loading) return;
    _checking = true;
    try {
      for (var tries = 1; mounted; tries++) {
        try {
          return await _checkExistingLogin();
        } catch (e) {
          log('[Auth] logins not readable: ${e.runtimeType}');
        }
        if (!mounted || state.status != LoginStatus.loading) return;
        final front = _inFront();
        state = state.copyWith(unreadable: !front || tries < 5);
        if (!front || tries >= 5) return;
        await Future<void>.delayed(_retryAfter);
      }
    } finally {
      _checking = false;
    }
  }

  Future<void> _checkExistingLogin() async {
    _setupDone = await _storage.read(key: _setupDoneKey) == 'true';
    final aktiia = await _aktiia.isLoggedIn;
    final garmin = await _garmin.isLoggedIn;
    final renpho = await _renpho.isLoggedIn;
    final aktiiaEmail = await _storage.read(key: 'aktiia_email');
    final garminEmail = await _storage.read(key: 'garmin_email');
    final renphoEmail = await _storage.read(key: 'renpho_email');
    final hilo = await _storage.read(key: 'hilo_mac_address') != null;
    final polar = await oauthTokenStore.isConnected('polar');
    final suunto = await oauthTokenStore.isConnected('suunto');
    final coros = await oauthTokenStore.isConnected('coros');
    if (!mounted) return;

    final anyConnected =
        aktiia || garmin || renpho || hilo || polar || suunto || coros;
    state = AuthState(
      aktiiaConnected: aktiia,
      aktiiaEmail: aktiiaEmail,
      garminConnected: garmin,
      garminEmail: garminEmail,
      renphoConnected: renpho,
      renphoEmail: renphoEmail,
      status: anyConnected || _setupDone
          ? LoginStatus.loggedIn
          : LoginStatus.needsOnboarding,
    );
  }

  /// Called when a client reports its session is gone (401 on refresh).
  void markAktiiaDisconnected() {
    _aktiia.logout();
    state = state.copyWith(aktiiaConnected: false);
  }

  void markGarminDisconnected() {
    _garmin.logout();
    state = state.copyWith(garminConnected: false);
  }

  void markRenphoDisconnected() {
    _renpho.logout();
    state = state.copyWith(renphoConnected: false);
  }

  Future<void> loginAktiia(String email, String password) async {
    await _aktiia.login(email, password);
    await _storage.write(key: 'aktiia_email', value: email);
    state = state.copyWith(
      aktiiaConnected: true,
      aktiiaEmail: email,
      status: LoginStatus.loggedIn,
    );
  }

  Future<void> loginRenpho(String email, String password) async {
    await _renpho.login(email, password);
    await _storage.write(key: 'renpho_email', value: email);
    state = state.copyWith(renphoConnected: true, renphoEmail: email);
  }

  Future<void> loginGarmin(String email, String password) async {
    await _garmin.login(email, password);
    await _storage.write(key: 'garmin_email', value: email);
    state = state.copyWith(
      garminConnected: true,
      garminEmail: email,
      status: LoginStatus.loggedIn,
    );
  }

  Future<void> loginGarminMfa(String email, String code) async {
    await _garmin.loginWithMfa(code);
    await _storage.write(key: 'garmin_email', value: email);
    state = state.copyWith(
      garminConnected: true,
      garminEmail: email,
      status: LoginStatus.loggedIn,
    );
  }

  /// Finishes setup, with or without an account; remembered for later starts.
  Future<void> skipGarmin() async {
    _setupDone = true;
    await _storage.write(key: _setupDoneKey, value: 'true');
    state = state.copyWith(status: LoginStatus.loggedIn);
  }

  Future<void> logoutRenpho() async {
    await _renpho.logout();
    await _storage.delete(key: 'renpho_email');
    state = AuthState(
      aktiiaConnected: state.aktiiaConnected,
      aktiiaEmail: state.aktiiaEmail,
      garminConnected: state.garminConnected,
      garminEmail: state.garminEmail,
      status: state.status,
    );
  }

  Future<void> logoutAktiia() async {
    await _aktiia.logout();
    await _storage.delete(key: 'aktiia_email');
    state = AuthState(
      garminConnected: state.garminConnected,
      garminEmail: state.garminEmail,
      renphoConnected: state.renphoConnected,
      renphoEmail: state.renphoEmail,
      status: state.garminConnected || _setupDone
          ? LoginStatus.loggedIn
          : LoginStatus.needsOnboarding,
    );
  }

  Future<void> logoutGarmin() async {
    await _garmin.logout();
    await _storage.delete(key: 'garmin_email');
    state = AuthState(
      aktiiaConnected: state.aktiiaConnected,
      aktiiaEmail: state.aktiiaEmail,
      renphoConnected: state.renphoConnected,
      renphoEmail: state.renphoEmail,
      status: state.aktiiaConnected || _setupDone
          ? LoginStatus.loggedIn
          : LoginStatus.needsOnboarding,
    );
  }
}
