import 'package:flutter_test/flutter_test.dart';
import 'package:metrics/metrics.dart';
import 'package:open_ring/core/records/epoch.dart';
import 'package:open_ring/core/records/health_record_kind.dart';
import 'package:open_ring/features/health_sync/domain/health_entries.dart'
    as health;
import 'package:open_ring/features/health_sync/infrastructure/drift_health_record_source.dart';
import 'package:open_ring/features/health_sync/infrastructure/health_outbox_dao.dart';
import 'package:open_ring/features/workout/domain/manual_workout.dart';
import 'package:open_ring/features/workout/domain/workout_session.dart';
import 'package:open_ring/features/workout/domain/workout_type.dart';
import 'package:open_ring/features/workout/infrastructure/drift_workout_history_reader.dart';
import 'package:open_ring/features/workout/infrastructure/drift_workout_store.dart';

import '../../../helpers/database.dart';
import '../../../helpers/workout_fakes.dart';

final start = DateTime(2026, 11, 28, 6, 30);

ManualWorkoutDraft draft({
  WorkoutType type = WorkoutType.running,
  DateTime? at,
  Duration duration = const Duration(minutes: 45),
  double? distanceMeters,
  String? note,
}) => ManualWorkoutDraft(
  type: type,
  start: at ?? start,
  duration: duration,
  distanceMeters: distanceMeters,
  note: note,
);

FinishedWorkout recordedAt(DateTime at) {
  final session = WorkoutSession(type: WorkoutType.running)..start(at);
  for (var s = 0; s <= 10; s++) {
    session
      ..addFix(fixAt(Duration(seconds: s), northMeters: s * 3.0))
      ..addHeartRate(130 + s, at.add(Duration(seconds: s)));
  }
  session.finish(at.add(const Duration(seconds: 20)));
  return session.finished();
}

void main() {
  group('criterion 2: saveManual writes one row and one outbox row', () {
    test('one workouts row with the manual fields', () async {
      final db = memoryDatabase();

      final id = await DriftWorkoutStore(db).saveManual(
        draft(distanceMeters: 5000, note: 'Treadmill'),
        weightKg: 70,
      );

      final row = await db.select(db.workouts).getSingle();
      expect(row.id, id);
      expect(row.source, 'manual');
      expect(row.note, 'Treadmill');
      expect(row.clientId, 'manual:${start.utcMs}');
      expect(row.activityType, 'running');
      expect(row.deviceId, isNull);
      expect(row.startUtcMs, start.utcMs);
      expect(row.endUtcMs, start.add(const Duration(minutes: 45)).utcMs);
      expect(row.elapsedMs, const Duration(minutes: 45).inMilliseconds);
      expect(row.distanceMeters, 5000);
      expect(row.averageHeartRate, isNull);
      expect(row.maxHeartRate, isNull);
    });

    test('no HR samples, route points or pauses', () async {
      final db = memoryDatabase();

      await DriftWorkoutStore(db).saveManual(draft(distanceMeters: 5000));

      expect(await rowCount(db, 'workout_hr_samples'), 0);
      expect(await rowCount(db, 'workout_route_points'), 0);
      expect(await rowCount(db, 'workout_pauses'), 0);
    });

    test('one health outbox row for the workout window', () async {
      final db = memoryDatabase();

      await DriftWorkoutStore(db).saveManual(draft());

      final rows = await HealthOutboxDao(db).all();
      expect(rows, hasLength(1));
      expect(rows.single.kind, HealthRecordKind.workout);
      expect(rows.single.deviceId, isNull);
      expect(
        (rows.single.fromUtcMs, rows.single.toUtcMs),
        (start.utcMs, start.add(const Duration(minutes: 45)).utcMs),
      );
    });

    test('the offset comes from the chosen local start', () async {
      final db = memoryDatabase();

      await DriftWorkoutStore(db).saveManual(draft());

      final row = await db.select(db.workouts).getSingle();
      expect(row.offsetMinutes, start.timeZoneOffset.inMinutes);
    });

    // Catches an offset taken from now only where the runner's zone is not UTC.
    test('a UTC start stores offset 0 whatever the local zone', () async {
      final db = memoryDatabase();
      final utcStart = DateTime.utc(2026, 11, 28, 9, 30);

      await DriftWorkoutStore(db).saveManual(
        ManualWorkoutDraft(
          type: WorkoutType.running,
          start: utcStart,
          duration: const Duration(minutes: 45),
        ),
      );

      final row = await db.select(db.workouts).getSingle();
      expect(row.offsetMinutes, 0);
    });

    test('a failed save leaves neither a row nor an outbox row', () async {
      final db = memoryDatabase();
      final store = DriftWorkoutStore(db);
      await store.saveManual(draft());

      await expectLater(store.saveManual(draft()), throwsA(anything));

      expect(await rowCount(db, 'workouts'), 1);
      expect(await rowCount(db, 'health_outbox'), 1);
    });

    test('an outbox write that fails rolls the workout row back', () async {
      final db = memoryDatabase();
      await db.customStatement(
        'CREATE TRIGGER refuse_outbox BEFORE INSERT ON health_outbox '
        "BEGIN SELECT RAISE(ABORT, 'disk full'); END",
      );

      await expectLater(
        DriftWorkoutStore(db).saveManual(draft()),
        throwsA(anything),
      );

      expect(await rowCount(db, 'workouts'), 0);
      expect(await rowCount(db, 'health_outbox'), 0);
    });

    test('a recorded workout stays recorded with no note', () async {
      final db = memoryDatabase();

      await DriftWorkoutStore(db)
          .save(recordedAt(workoutStart), at: workoutStart);

      final row = await db.select(db.workouts).getSingle();
      expect(row.source, 'recorded');
      expect(row.note, isNull);
    });
  });

  group('criterion 4: kcal from workoutEnergy', () {
    test('with a weight, kcal is workoutEnergy of the type MET', () async {
      final db = memoryDatabase();

      await DriftWorkoutStore(db).saveManual(draft(), weightKg: 70);

      final row = await db.select(db.workouts).getSingle();
      final expected = workoutEnergy(
        met: WorkoutType.running.met,
        kilograms: 70,
        elapsed: const Duration(minutes: 45),
      );
      expect(row.activeKilocalories, closeTo(expected, 1e-9));
      expect(row.activeKilocalories, closeTo(462, 1e-9));
    });

    test('the MET follows the chosen type', () async {
      final db = memoryDatabase();

      await DriftWorkoutStore(db)
          .saveManual(draft(type: WorkoutType.yoga), weightKg: 60);

      final row = await db.select(db.workouts).getSingle();
      expect(row.activeKilocalories, closeTo(1.5 * 60 * 0.75, 1e-9));
    });

    test('without a weight, kcal is null', () async {
      final db = memoryDatabase();

      await DriftWorkoutStore(db).saveManual(draft());

      final row = await db.select(db.workouts).getSingle();
      expect(row.activeKilocalories, isNull);
    });
  });

  group('criterion 5: a manual distance is not GPS', () {
    test('the saved workout has a distance and gps false', () async {
      final db = memoryDatabase();
      final id = await DriftWorkoutStore(db)
          .saveManual(draft(distanceMeters: 5000));

      final saved = await DriftWorkoutHistoryReader(db).byId(id);

      expect(saved, isNotNull);
      expect(saved!.workout.distanceMeters, 5000);
      expect(saved.workout.gps, isFalse);
    });

    test('a recorded workout with a distance keeps gps true', () async {
      final db = memoryDatabase();
      final store = DriftWorkoutStore(db);
      final id = await store.save(recordedAt(workoutStart), at: workoutStart);

      final saved = await DriftWorkoutHistoryReader(db).byId(id);

      expect(saved!.workout.gps, isTrue);
    });
  });

  group('history reader', () {
    test('a manual entry is listed with manual true', () async {
      final db = memoryDatabase();
      final id = await DriftWorkoutStore(db).saveManual(draft());

      final items = await DriftWorkoutHistoryReader(db).recent(limit: 10);

      expect(items.single.id, id);
      expect(items.single.manual, isTrue);
      expect(items.single.elapsed, const Duration(minutes: 45));
    });

    test('a recorded workout is never marked manual', () async {
      final db = memoryDatabase();
      await DriftWorkoutStore(db)
          .save(recordedAt(workoutStart), at: workoutStart);

      final items = await DriftWorkoutHistoryReader(db).recent(limit: 10);

      expect(items.single.manual, isFalse);
    });
  });

  group('review focus', () {
    test('a manual and a recorded workout at the same ms both save', () async {
      final db = memoryDatabase();
      final store = DriftWorkoutStore(db);
      final at = DateTime.utc(2026, 11, 28, 6, 30);
      await store.save(recordedAt(at), at: at);

      await store.saveManual(draft(at: at));

      final ids = (await db.select(db.workouts).get()).map((w) => w.clientId);
      expect(ids, ['phone:${at.utcMs}', 'manual:${at.utcMs}']);
    });

    test(
      'the manual health entry id differs from a phone workout id',
      () async {
        final db = memoryDatabase();
        final at = DateTime.utc(2026, 11, 28, 6, 30);
        await DriftWorkoutStore(db).saveManual(draft(at: at));
        final entry = (await HealthOutboxDao(db).due(at)).single;

        final batches = await DriftHealthRecordSource(db)
            .batches(entry, batchSize: 200);

        final written = batches.single.entries.single as health.WorkoutEntry;
        expect(
          written.id,
          isNot(
            health.HealthRecordId.of(
              health.HealthRecordId.phone,
              health.HealthEntryType.workout,
              at,
            ),
          ),
        );
      },
    );

    test('deleting while the outbox row is pending writes nothing', () async {
      final db = memoryDatabase();
      final store = DriftWorkoutStore(db);
      final id = await store.saveManual(draft());

      final removed = await store.delete(id);
      final due = await HealthOutboxDao(db)
          .due(start.add(const Duration(days: 1)));
      final batches = <health.HealthEntry>[];
      for (final entry in due) {
        for (final batch in await DriftHealthRecordSource(
          db,
        ).batches(entry, batchSize: 200)) {
          batches.addAll(batch.entries);
        }
      }

      expect(removed, isTrue);
      expect(await rowCount(db, 'workouts'), 0);
      expect(batches, isEmpty);
    });

    test('the health entry carries manualEntry true', () async {
      final db = memoryDatabase();
      await DriftWorkoutStore(db).saveManual(draft(), weightKg: 70);
      final entry = (await HealthOutboxDao(db).due(start)).single;

      final batches = await DriftHealthRecordSource(db)
          .batches(entry, batchSize: 200);

      final written = batches.single.entries.single as health.WorkoutEntry;
      expect(written.manualEntry, isTrue);
      expect(written.heartRate, isEmpty);
      expect(written.route, isEmpty);
    });

    test('a recorded health entry carries manualEntry false', () async {
      final db = memoryDatabase();
      await DriftWorkoutStore(db)
          .save(recordedAt(workoutStart), at: workoutStart);
      final entry = (await HealthOutboxDao(db).due(workoutStart)).single;

      final batches = await DriftHealthRecordSource(db)
          .batches(entry, batchSize: 200);

      final written = batches.single.entries.single as health.WorkoutEntry;
      expect(written.manualEntry, isFalse);
    });
  });
}
