import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';

import '../db/database.dart';

import 'package:fjelia_core/models/indoor_recording.dart';
import 'package:fjelia_core/utils/geo.dart';
import 'package:fjelia_core/utils/log.dart';

import 'activity_blood_pressure.dart';

import 'package:fjelia_core/services/hr_zone_model.dart'
    show zonePercentFromActiveSamples;

class IndoorRecordingService {
  IndoorRecordingService(this.db, {this.journals});
  final AppDatabase db;

  /// Where the lines between two full saves go; null, or not to be had:
  /// every save is a full one.
  final Future<Directory> Function()? journals;

  /// How much of each running recording is stored.
  final _stored = <String, ({int samples, int route})>{};

  Future<File> _journal(String id) async =>
      File('${(await journals!()).path}/recording_$id.jsonl');

  /// What a recording cut off by the end of the app still had in its journal
  /// goes into the database, before anything reads or writes there.
  late final Future<void> _recovered = _recover();

  Future<void> _recover() async {
    if (journals == null) return;
    try {
      final dir = await journals!();
      if (!await dir.exists()) return;
      await for (final file in dir.list()) {
        final id = RegExp(r'recording_([^/\\]+)\.jsonl$')
            .firstMatch(file.path)
            ?.group(1);
        if (file is! File || id == null) continue;
        try {
          final row = await _row(id);
          final now = row == null || row.status == 'saved'
              ? null
              : IndoorCapture.withProgress(
                  jsonDecode(row.dataJson) as Map<String, dynamic>,
                  // A torn end may not even be text.
                  const LineSplitter().convert(
                    utf8.decode(await file.readAsBytes(), allowMalformed: true),
                  ),
                );
          if (now != null) {
            await (db.update(
              db.indoorRecordings,
            )..where((t) => t.recordingId.equals(id))).write(
              IndoorRecordingsCompanion(
                updatedAt: Value(DateTime.now().toUtc()),
                dataJson: Value(jsonEncode(now)),
              ),
            );
          }
          await file.delete();
        } catch (e) {
          log('[Record] journal not read: ${e.runtimeType}');
        }
      }
    } catch (e) {
      log('[Record] no journals: ${e.runtimeType}');
    }
  }

  Future<IndoorRecording?> _row(String id) => (db.select(
    db.indoorRecordings,
  )..where((t) => t.recordingId.equals(id))).getSingleOrNull();

  Future<void> _forgetJournal(String id) async {
    _stored.remove(id);
    if (journals == null) return;
    try {
      final file = await _journal(id);
      if (await file.exists()) await file.delete();
    } catch (e) {
      log('[Record] journal stays: ${e.runtimeType}');
    }
  }

  Future<List<BpMeasurement>> bloodPressure(IndoorCapture capture) async {
    if (!capture.includeBloodPressure || capture.samples.isEmpty) return [];
    final end = DateTime.fromMillisecondsSinceEpoch(
      capture.samples.last['t']!.round(),
      isUtc: true,
    );
    final rows =
        await (db.select(db.bpMeasurements)..where(
              (t) => t.measuredAt.isBetweenValues(capture.startedAt, end),
            ))
            .get();
    return rows.where((r) => bloodPressureDuringActivity(capture, r)).toList()
      ..sort((a, b) => a.measuredAt.compareTo(b.measuredAt));
  }

  Stream<List<IndoorRecording>> watchPending({bool manual = false}) =>
      Stream.fromFuture(_recovered)
          .asyncExpand(
            (_) =>
                (db.select(db.indoorRecordings)
                      ..where((t) => t.status.equals('saved').not())
                      ..orderBy([(t) => OrderingTerm.desc(t.startedAt)]))
                    .watch(),
          )
          .map(
            (rows) => rows.where((row) {
              try {
                return (jsonDecode(row.dataJson)['data_protocol'] ==
                        'manual') ==
                    manual;
              } catch (_) {
                return false;
              }
            }).toList(),
          );

  /// Saves all of [capture].
  Future<void> checkpoint(IndoorCapture capture, String status) async {
    await _recovered;
    final stored = (
      samples: capture.samples.length,
      route: capture.route.length,
    );
    await _write(capture, status);
    // In the database now: from here on only what is new.
    await _forgetJournal(capture.id);
    if (status == 'recording') _stored[capture.id] = stored;
  }

  Future<void> _write(IndoorCapture capture, String status) => db
      .into(db.indoorRecordings)
      .insertOnConflictUpdate(
        IndoorRecordingsCompanion.insert(
          recordingId: capture.id,
          startedAt: capture.startedAt,
          updatedAt: DateTime.now().toUtc(),
          status: status,
          dataJson: jsonEncode(capture.toJson()),
        ),
      );

  /// Saves what a running [capture] gained since the last save. Writing all
  /// of it every five seconds was gigabytes over a long run.
  Future<void> progress(IndoorCapture capture) async {
    final stored = _stored[capture.id];
    if (stored == null || journals == null) {
      return checkpoint(capture, 'recording');
    }
    final now = (samples: capture.samples.length, route: capture.route.length);
    try {
      final line = jsonEncode(
        capture.progressJson(
          fromSample: stored.samples,
          fromRoute: stored.route,
        ),
      );
      final file = await _journal(capture.id);
      await file.parent.create(recursive: true);
      await file.writeAsString('$line\n', mode: FileMode.append, flush: true);
      _stored[capture.id] = now;
    } catch (e) {
      log('[Record] journal not written: ${e.runtimeType}');
      await checkpoint(capture, 'recording');
    }
  }

  Future<IndoorCapture?> load(String id) async {
    await _recovered;
    final row = await _row(id);
    return row == null
        ? null
        : IndoorCapture.fromJson(
            jsonDecode(row.dataJson) as Map<String, dynamic>,
          );
  }

  Future<String> save(IndoorCapture capture, {required List<int> zones}) async {
    await _recovered;
    final id = await _save(capture, zones);
    await _forgetJournal(id);
    return id;
  }

  Future<String> _save(IndoorCapture capture, List<int> zones) =>
      db.transaction(() async {
        if (capture.elapsedMs < 1000 || capture.samples.isEmpty) {
          throw StateError('Record at least one second before saving.');
        }
        final existing = await db.getActivityById(capture.id);
        if (existing != null) return capture.id;
        // A previously deleted activity must not be silently resurrected by a
        // stale checkpoint or a second tap of Save.
        final deleted = await (db.select(
          db.deletedActivities,
        )..where((t) => t.activityId.equals(capture.id))).getSingleOrNull();
        if (deleted != null) {
          throw StateError('This recording was already deleted.');
        }
        final json = jsonEncode(capture.samples);
        final zoneFractions = zonePercentFromActiveSamples(
          json,
          zones,
          capture.elapsedMs / 1000,
        );
        await db
            .into(db.activityRecords)
            .insert(
              ActivityRecordsCompanion.insert(
                activityId: capture.id,
                name: capture.name,
                type: capture.activityType,
                startDate: capture.startedAt,
                durationSeconds: (capture.elapsedMs / 1000).round(),
                distanceMeters: Value(capture.totals['d']),
                avgHeartRate: Value(capture.average('hr')),
                maxHeartRate: Value(capture.maximum('hr')),
                avgWatts: Value(capture.average('w')),
                // The machine's climb, else the one in the GPS altitude.
                totalElevation: Value(
                  capture.totals['ascent'] ??
                      ascentMeters(
                        capture.samples.map((s) => s['ele']?.toDouble()),
                      ),
                ),
                hrZonesJson: Value(
                  zoneFractions == null ? null : jsonEncode(zoneFractions),
                ),
                metricsJson: Value(json),
                gpxJson: Value(
                  capture.route.isEmpty ? null : jsonEncode(capture.route),
                ),
                source: Value(capture.isManual ? 'manual_recording' : 'ftms'),
                calories: Value(capture.totals['kcal']),
                maxSpeedMps: Value(capture.maximum('spd')),
                movingDurationSeconds: Value(
                  capture.isManual ? null : (capture.movingMs / 1000).round(),
                ),
                plannedWorkoutName: Value(
                  capture.sessionId == null ? null : capture.name,
                ),
                plannedStepsJson: Value(capture.plannedStepsJson),
                plannedDurationSeconds: Value(capture.plannedDurationSeconds),
              ),
            );
        if (capture.ecgRecordingIds.isNotEmpty) {
          await (db.update(db.ecgRecordings)..where(
                (t) =>
                    t.recordingId.isIn(capture.ecgRecordingIds) &
                    (t.activityId.isNull() | t.activityId.equals(capture.id)),
              ))
              .write(EcgRecordingsCompanion(activityId: Value(capture.id)));
        }
        final sessionId = capture.sessionId;
        if (sessionId != null) {
          final session = await (db.select(
            db.trainingSessions,
          )..where((t) => t.id.equals(sessionId))).getSingleOrNull();
          final link = await (db.select(
            db.sessionActuals,
          )..where((t) => t.sessionId.equals(sessionId))).getSingleOrNull();
          if (session != null &&
              session.status != 'skipped' &&
              link?.activityId == null) {
            await db
                .into(db.sessionActuals)
                .insertOnConflictUpdate(
                  SessionActualsCompanion(
                    sessionId: Value(sessionId),
                    activityId: Value(capture.id),
                    startedAt: Value(capture.startedAt),
                    completedAt: Value(
                      DateTime.fromMillisecondsSinceEpoch(
                        capture.samples.last['t']!.toInt(),
                        isUtc: true,
                      ),
                    ),
                    avgHrBpm: Value(capture.average('hr')?.round()),
                    maxHrBpm: Value(capture.maximum('hr')?.round()),
                    avgPowerWatts: Value(capture.average('w')?.round()),
                  ),
                );
            await (db.update(
              db.trainingSessions,
            )..where((t) => t.id.equals(sessionId))).write(
              TrainingSessionsCompanion(
                status: const Value('completed'),
                actualDurationMin: Value((capture.elapsedMs / 60000).round()),
                dateModified: Value(DateTime.now()),
              ),
            );
          }
        }
        await _write(capture, 'saved');
        await db.deduplicateActivities();
        return capture.id;
      });

  Future<void> discard(String id) async {
    await _recovered;
    final row = await _row(id);
    if (row?.status == 'saved') {
      throw StateError('Delete saved workouts from activity history.');
    }
    await (db.delete(
      db.indoorRecordings,
    )..where((t) => t.recordingId.equals(id))).go();
    await _forgetJournal(id);
  }
}
