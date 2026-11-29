import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_ring/core/clock/clock.dart';
import 'package:open_ring/features/workout/application/workout_history_providers.dart';
import 'package:open_ring/features/workout/domain/workout_history.dart';
import 'package:open_ring/features/workout/domain/workout_type.dart';
import 'package:open_ring/features/workout/infrastructure/drift_workout_store.dart';
import 'package:open_ring/features/workout/infrastructure/drift_workout_history_reader.dart';
import 'package:open_ring/features/workout/domain/manual_workout.dart';
import 'package:open_ring/features/workout/presentation/recent_workouts_card.dart';
import 'package:open_ring/features/workout/presentation/workout_summary_screen.dart';

import '../../../helpers/database.dart';
import '../../../helpers/layout_harness.dart';
import '../../../helpers/workout_fakes.dart';
import 'workout_scenarios.dart';

final _now = DateTime(2026, 11, 28, 8);

final class _Reader implements WorkoutHistoryReader {
  const new(this.items);

  final List<WorkoutListItem> items;

  @override
  Future<List<WorkoutListItem>> recent({required int limit}) async => items;

  @override
  Future<SavedWorkout?> byId(int id) async => null;

  @override
  Future<List<SavedWorkout>> routed({
    required DateTime from,
    required DateTime to,
    required Set<WorkoutType> types,
  }) async => const [];

  @override
  Future<List<WorkoutListItem>> intersecting({
    required DateTime from,
    required DateTime to,
  }) async => items;
}

WorkoutListItem _item(int id, {required bool manual, required int hour}) =>
    WorkoutListItem(
      id: id,
      type: WorkoutType.running,
      start: DateTime(2026, 11, 28, hour),
      end: DateTime(2026, 11, 28, hour, 45),
      utcOffset: DateTime(2026, 11, 28, hour).timeZoneOffset,
      elapsed: const Duration(minutes: 45),
      manual: manual,
    );

Future<void> _pumpCard(
  WidgetTester tester,
  LayoutCase c,
  List<WorkoutListItem> items,
) => pumpWorkout(
  tester,
  const Scaffold(body: SingleChildScrollView(child: RecentWorkoutsCard())),
  WorkoutRig(),
  c: c,
  size: tallPhone,
  overrides: [
    clockProvider.overrideWithValue(() => _now),
    workoutHistoryReaderProvider.overrideWithValue(_Reader(items)),
  ],
);

void main() {
  group('criterion 7: history shows the manual mark', () {
    for (final c in layoutMatrix()) {
      testWidgets('a manual entry carries the mark and a recorded one does not '
          'at $c', (tester) async {
        await _pumpCard(tester, c, [
          _item(1, manual: true, hour: 6),
          _item(2, manual: false, hour: 4),
        ]);

        expect(find.byKey(RecentWorkoutsKeys.item(1)), findsOneWidget);
        expect(find.byKey(RecentWorkoutsKeys.item(2)), findsOneWidget);
        expect(
          find.descendant(
            of: find.byKey(RecentWorkoutsKeys.item(1)),
            matching: find.byKey(RecentWorkoutsKeys.manual(1)),
          ),
          findsOneWidget,
        );
        expect(find.byKey(RecentWorkoutsKeys.manual(2)), findsNothing);
      });
    }
  });

  group('criterion 5: the summary of a manual entry with a distance', () {
    testWidgets('shows neither a route card nor the empty route card', (
      tester,
    ) async {
      final db = memoryDatabase();
      final id = await tester.runAsync<int>(
        () => DriftWorkoutStore(db).saveManual(
          ManualWorkoutDraft(
            type: WorkoutType.running,
            start: DateTime(2026, 11, 28, 6, 30),
            duration: const Duration(minutes: 45),
            distanceMeters: 5000,
          ),
          weightKg: 70,
        ),
      );

      await pumpWorkout(
        tester,
        WorkoutSummaryScreen(workoutId: id!),
        WorkoutRig(),
        size: tallPhone,
        overrides: [
          workoutHistoryReaderProvider.overrideWithValue(
            DriftWorkoutHistoryReader(db),
          ),
        ],
      );
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pumpAndSettle();

      expect(find.text('Running'), findsOneWidget);
      expect(find.byKey(WorkoutSummaryKeys.route), findsNothing);
      expect(find.byKey(WorkoutSummaryKeys.noRoute), findsNothing);
    });
  });
}
