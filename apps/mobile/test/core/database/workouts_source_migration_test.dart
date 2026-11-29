import 'package:drift/drift.dart' hide isNull;
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_ring/core/database/app_database.dart';

import '../../drift/app/generated/schema.dart';

const _insertV21 =
    'INSERT INTO workouts (id, client_id, activity_type, device_id, '
    'start_utc_ms, end_utc_ms, offset_minutes, distance_meters, '
    'active_kilocalories, elapsed_ms, average_heart_rate, max_heart_rate, '
    'effort_rating, checkpoint_utc_ms) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, '
    '?, ?, ?, ?)';

Future<AppDatabase> _openFromV21() async {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final schema = await SchemaVerifier(GeneratedHelper()).schemaAt(21);
  schema.rawDatabase
    ..execute(_insertV21, [
      1,
      'phone:1762758000000',
      'running',
      null,
      1762758000000,
      1762759800000,
      -180,
      5000.0,
      300.0,
      1800000,
      140,
      170,
      6,
      null,
    ])
    ..execute(_insertV21, [
      2,
      'ring:1762844400000',
      'walking',
      'R09_C0FE',
      1762844400000,
      1762846200000,
      0,
      null,
      null,
      1800000,
      null,
      null,
      null,
      null,
    ]);
  final db = AppDatabase(schema.newConnection());
  addTearDown(db.close);
  return db;
}

void main() {
  test('criterion 1: v21 rows migrate with source recorded', () async {
    final db = await _openFromV21();

    final rows = await db
        .customSelect('SELECT id, source FROM workouts ORDER BY id')
        .get();

    expect(rows.map((r) => (r.read<int>('id'), r.read<String>('source'))), [
      (1, 'recorded'),
      (2, 'recorded'),
    ]);
  });

  test('criterion 1: migrated rows have a null note', () async {
    final db = await _openFromV21();

    final rows = await db.customSelect('SELECT note FROM workouts').get();

    expect(rows, hasLength(2));
    expect(rows.map((r) => r.readNullable<String>('note')), [null, null]);
  });

  test('criterion 1: every other column of an existing row is kept', () async {
    final db = await _openFromV21();

    final row = await (db.select(
      db.workouts,
    )..where((w) => w.id.equals(1))).getSingle();

    expect(row.clientId, 'phone:1762758000000');
    expect(row.activityType, 'running');
    expect(row.deviceId, isNull);
    expect(row.startUtcMs, 1762758000000);
    expect(row.endUtcMs, 1762759800000);
    expect(row.offsetMinutes, -180);
    expect(row.distanceMeters, 5000);
    expect(row.activeKilocalories, 300);
    expect(row.elapsedMs, 1800000);
    expect(row.averageHeartRate, 140);
    expect(row.maxHeartRate, 170);
    expect(row.effortRating, 6);
    final source = await db
        .customSelect('SELECT source FROM workouts WHERE id = 1')
        .getSingle();
    expect(source.read<String>('source'), 'recorded');
  });

  test('criterion 1: the database lands on schema 22', () async {
    final db = await _openFromV21();

    final version = await db.customSelect('PRAGMA user_version').getSingle();

    expect(version.read<int>('user_version'), 22);
  });

  test(
    'criterion 1: a row inserted after the upgrade defaults to recorded',
    () async {
      final db = await _openFromV21();

      await db.customStatement(
        'INSERT INTO workouts (client_id, activity_type, start_utc_ms, '
        'offset_minutes) VALUES (?, ?, ?, ?)',
        ['phone:1', 'running', 1, 0],
      );

      final row = await db
          .customSelect(
            'SELECT source FROM workouts WHERE client_id = ?',
            variables: [const Variable<String>('phone:1')],
          )
          .getSingle();
      expect(row.read<String>('source'), 'recorded');
    },
  );
}
