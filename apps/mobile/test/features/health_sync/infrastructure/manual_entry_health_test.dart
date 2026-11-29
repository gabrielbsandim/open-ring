import 'package:flutter_test/flutter_test.dart';
import 'package:health/health.dart';
import 'package:open_ring/core/database/app_database.dart';
import 'package:open_ring/core/records/health_record_kind.dart';
import 'package:open_ring/features/health_sync/domain/health_entries.dart';
import 'package:open_ring/features/health_sync/domain/health_writer.dart';
import 'package:open_ring/features/health_sync/infrastructure/drift_health_record_source.dart';
import 'package:open_ring/features/health_sync/infrastructure/health_outbox_dao.dart';
import 'package:open_ring/features/health_sync/infrastructure/health_plugin_gateway.dart';
import 'package:open_ring/features/health_sync/infrastructure/plugin_health_writer.dart';
import 'package:open_ring/features/workout/domain/manual_workout.dart';
import 'package:open_ring/features/workout/domain/workout_session.dart';
import 'package:open_ring/features/workout/domain/workout_type.dart';
import 'package:open_ring/features/workout/infrastructure/drift_workout_store.dart';
import 'package:ring_driver/ring_driver.dart';

import '../../../helpers/database.dart';
import '../../../helpers/workout_fakes.dart';

class _FakeHealth extends Fake implements Health {
  final workoutMethods = <RecordingMethod>[];

  @override
  Future<String?> writeWorkoutDataUUID({
    required HealthWorkoutActivityType activityType,
    required DateTime start,
    required DateTime end,
    int? totalEnergyBurned,
    HealthDataUnit totalEnergyBurnedUnit = HealthDataUnit.KILOCALORIE,
    int? totalDistance,
    HealthDataUnit totalDistanceUnit = HealthDataUnit.METER,
    String? title,
    RecordingMethod recordingMethod = RecordingMethod.automatic,
  }) async {
    workoutMethods.add(recordingMethod);
    return 'uuid-1';
  }
}

final class _Gateway implements HealthGateway {
  final manualFlags = <bool>[];

  @override
  Future<bool> available() async => true;

  @override
  Future<bool> hasWriteAccess(List<HealthDataType> types) async => true;

  @override
  Future<bool> requestWriteAccess(List<HealthDataType> types) async => true;

  @override
  Future<bool> write(
    HealthDataType type,
    double value, {
    required DateTime start,
    required DateTime end,
    required String clientRecordId,
    required int version,
  }) async => true;

  @override
  Future<bool> delete(
    HealthDataType type, {
    required DateTime from,
    required DateTime to,
  }) async => true;

  @override
  Future<String?> writeWorkout({
    required HealthWorkoutActivityType type,
    required DateTime start,
    required DateTime end,
    int? kilocalories,
    int? meters,
    bool manualEntry = false,
  }) async {
    manualFlags.add(manualEntry);
    return 'uuid-1';
  }

  @override
  Future<bool> writeRoute(
    String workoutId,
    List<WorkoutRouteLocation> route,
  ) async => true;
}

final class _Sleep implements SleepSessionWriter {
  @override
  Future<void> deleteRange({
    required DateTime from,
    required DateTime to,
  }) async {}

  @override
  Future<void> write(SleepEntry night, {required int version}) async {}
}

final class _Series implements HeartRateSeriesWriter {
  @override
  Future<void> deleteRange({
    required DateTime from,
    required DateTime to,
  }) async {}

  @override
  Future<void> write(
    List<HeartRateSeriesEntry> series, {
    required int version,
    required bool active,
  }) async {}
}

final from = DateTime.utc(2026, 11, 28, 6);
final to = DateTime.utc(2026, 11, 28, 7);

PluginHealthWriter _writer(_Gateway gateway) => PluginHealthWriter(
  gateway,
  HealthPlatform.healthConnect,
  sleepSessions: _Sleep(),
  heartRateSeries: _Series(),
);

HealthWriteBatch _batch(WorkoutEntry entry) => HealthWriteBatch(
  kind: HealthRecordKind.workout,
  from: from,
  to: to,
  version: 1,
  entries: [entry],
);

Future<void> _writeWorkout(HealthPluginGateway gateway, {bool manual = false}) =>
    gateway.writeWorkout(
      type: HealthWorkoutActivityType.RUNNING,
      start: from,
      end: to,
      kilocalories: 300,
      meters: 5000,
      manualEntry: manual,
    );

void main() {
  group('criterion 6: the plugin gateway picks the recording method', () {
    test('Health Connect manualEntry true sends MANUAL_ENTRY (active)', () async {
      final health = _FakeHealth();
      final gateway = HealthPluginGateway(health, HealthPlatform.healthConnect);

      await _writeWorkout(gateway, manual: true);

      expect(health.workoutMethods, [RecordingMethod.active]);
    });

    test('Health Connect manualEntry false keeps the recorded method', () async {
      final health = _FakeHealth();
      final gateway = HealthPluginGateway(health, HealthPlatform.healthConnect);

      await _writeWorkout(gateway, manual: false);

      expect(health.workoutMethods, [RecordingMethod.manual]);
    });

    test('the default is not a manual entry', () async {
      final health = _FakeHealth();
      final gateway = HealthPluginGateway(health, HealthPlatform.healthConnect);

      await _writeWorkout(gateway);

      expect(health.workoutMethods, [RecordingMethod.manual]);
    });
  });

  group('criterion 6: the writer passes manualEntry to the gateway', () {
    test('a manual entry reaches the gateway as true', () async {
      final gateway = _Gateway();
      final entry = WorkoutEntry(
        id: 'manual-1',
        start: from,
        end: to,
        activityType: 'running',
        manualEntry: true,
      );

      await _writer(gateway).replace(_batch(entry));

      expect(gateway.manualFlags, [true]);
    });

    test('a recorded entry reaches the gateway as false', () async {
      final gateway = _Gateway();
      final entry = WorkoutEntry(
        id: 'run-1',
        start: from,
        end: to,
        activityType: 'running',
      );

      await _writer(gateway).replace(_batch(entry));

      expect(gateway.manualFlags, [false]);
    });
  });

  group('criterion 6: from the saved row to the gateway', () {
    test('a saved manual workout is written as manual', () async {
      final db = memoryDatabase();
      final start = DateTime.utc(2026, 11, 28, 6, 30);
      await DriftWorkoutStore(db).saveManual(
        ManualWorkoutDraft(
          type: WorkoutType.running,
          start: start,
          duration: const Duration(minutes: 45),
          distanceMeters: 5000,
        ),
        weightKg: 70,
      );
      final gateway = _Gateway();

      await _drain(db, gateway, start);

      expect(gateway.manualFlags, [true]);
    });

    test('a saved recorded workout is written as not manual', () async {
      final db = memoryDatabase();
      final session = WorkoutSession(type: WorkoutType.running)
        ..start(workoutStart);
      for (var s = 0; s <= 10; s++) {
        session.addFix(fixAt(Duration(seconds: s), northMeters: s * 3.0));
      }
      session.finish(workoutStart.add(const Duration(seconds: 20)));
      await DriftWorkoutStore(db).save(session.finished(), at: workoutStart);
      final gateway = _Gateway();

      await _drain(db, gateway, workoutStart);

      expect(gateway.manualFlags, [false]);
    });
  });
}

Future<void> _drain(AppDatabase db, _Gateway gateway, DateTime at) async {
  final entries = await HealthOutboxDao(db).due(at.add(const Duration(days: 1)));
  for (final entry in entries) {
    final batches = await DriftHealthRecordSource(
      db,
    ).batches(entry, batchSize: 200);
    for (final batch in batches) {
      await _writer(gateway).replace(batch);
    }
  }
  expect(entries, isNotEmpty);
}
