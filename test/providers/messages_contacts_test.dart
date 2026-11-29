import 'dart:convert';

import 'package:drift/native.dart';
import 'package:fjelia/db/database.dart';
import 'package:fjelia/providers/database_provider.dart';
import 'package:fjelia/providers/messages_provider.dart';
import 'package:fjelia_data/messages.dart';
import 'package:fjelia_sync/fjelia_sync.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

class _Memory implements SecretStore {
  final values = <String, String>{};
  @override
  Future<String?> read(String key) async => values[key];
  @override
  Future<void> write(String key, String value) async => values[key] = value;
  @override
  Future<void> delete(String key) async => values.remove(key);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('only people of a link that holds can be written to', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final store = _Memory();
    final me = (await PersonIdentity.create(
      store,
      deviceName: 'Ana phone',
      platform: 'ios',
    )).identity;
    FlutterSecureStorage.setMockInitialValues(store.values);
    Future<(PersonIdentity, CoachLink)> coach(String name) async {
      final c = (await PersonIdentity.create(
        _Memory(),
        deviceName: '$name Mac',
        platform: 'macos',
      )).identity;
      final record = CoachLink.record(
        coach: c.personId,
        athlete: me.personId,
        now: DateTime.utc(2026, 11, 2),
      );
      final link = CoachLink.verified(
        jsonDecode(
          jsonEncode({
            'link': record,
            'coach_sig': CoachLink.sign(c.person, record),
            'athlete_sig': CoachLink.sign(me.person, record),
          }),
        ),
        coachKey: c.person.spki,
        athleteKey: me.person.spki,
      )!;
      await db.installMessages();
      await db.savePerson(
        MessagePerson(
          person: c.personId,
          name: name,
          role: PersonRole.coach,
          deviceList: jsonEncode(c.signedList),
          listVersion: 1,
        ),
      );
      await db.saveSyncLink(link.toStored());
      return (c, link);
    }

    final (kim, _) = await coach('Kim');
    final (demo, demoLink) = await coach('Demo Coach');
    // Coaching with Demo Coach ended.
    final ended = demoLink.takingEnd(
      jsonDecode(jsonEncode(demoLink.signEnd(me.person))),
      coachKey: demo.person.spki,
      athleteKey: me.person.spki,
    )!;
    await db.saveSyncLink(ended.toStored());
    // A coach once seen, never linked.
    await db.savePerson(
      const MessagePerson(
        person: 'stranger',
        name: 'Coach Alex',
        role: PersonRole.coach,
      ),
    );

    final container = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(db)],
    );
    addTearDown(container.dispose);
    final contacts = await container.read(messagesProvider.notifier).contacts();
    expect([for (final p in contacts) p.name], ['Kim']);
    expect(contacts.single.person, kim.personId);
  });
}
