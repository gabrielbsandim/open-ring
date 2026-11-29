import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_ring/core/widgets/state_views.dart';
import 'package:open_ring/features/settings/domain/unit_system.dart';
import 'package:open_ring/features/workout/domain/manual_workout.dart';
import 'package:open_ring/features/workout/domain/workout_history.dart';
import 'package:open_ring/features/workout/domain/workout_session.dart';
import 'package:open_ring/features/workout/domain/workout_store.dart';
import 'package:open_ring/features/workout/domain/workout_type.dart';
import 'package:open_ring/features/workout/presentation/manual_workout_sheet.dart';

import '../../../helpers/layout_harness.dart';
import '../../../helpers/workout_fakes.dart';
import 'workout_scenarios.dart';

final _now = DateTime(2026, 11, 28, 8);
const _open = Key('open_manual_sheet');

final class _Store implements WorkoutStore, WorkoutHistoryReader {
  new({this.existing = const [], this.failReads = false});

  final List<WorkoutListItem> existing;
  final bool failReads;
  final saved = <(ManualWorkoutDraft, double?)>[];

  @override
  Future<int> saveManual(ManualWorkoutDraft draft, {double? weightKg}) async {
    saved.add((draft, weightKg));
    return saved.length;
  }

  @override
  Future<List<WorkoutListItem>> recent({required int limit}) async => existing;

  @override
  Future<List<WorkoutListItem>> intersecting({
    required DateTime from,
    required DateTime to,
  }) async {
    if (failReads) throw StateError('database is locked');
    return existing;
  }

  @override
  Future<SavedWorkout?> byId(int id) async => null;

  @override
  Future<List<SavedWorkout>> routed({
    required DateTime from,
    required DateTime to,
    required Set<WorkoutType> types,
  }) async => const [];

  @override
  Future<int> save(FinishedWorkout workout, {required DateTime at}) =>
      throw UnimplementedError();

  @override
  Future<bool> delete(int id) async => false;

  @override
  Future<void> checkpoint(
    WorkoutSession session, {
    required DateTime at,
  }) async {}

  @override
  Future<void> dropCheckpoint(WorkoutSession session) async {}
}

class _Host extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: TextButton(
        key: _open,
        onPressed: () => showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          builder: (_) => const SafeArea(child: ManualWorkoutSheet()),
        ),
        child: const Text('open'),
      ),
    ),
  );
}

Future<void> _pump(
  WidgetTester tester,
  _Store store,
  LayoutCase c, {
  UnitSystem units = UnitSystem.metric,
}) async {
  await pumpWorkout(
    tester,
    const _Host(),
    WorkoutRig(store: store, units: units, now: _now),
    c: c,
    size: tallPhone,
  );
  await tester.tap(find.byKey(_open));
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, Key key) async {
  await tester.ensureVisible(find.byKey(key));
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(key));
  await tester.pumpAndSettle();
}

Future<void> _enter(WidgetTester tester, Key key, String text) async {
  await tester.ensureVisible(find.byKey(key));
  await tester.enterText(find.byKey(key), text);
  await tester.pumpAndSettle();
}

Future<void> _ok(WidgetTester tester) async {
  final label = MaterialLocalizations.of(
    tester.element(find.byType(Dialog).last),
  ).okButtonLabel;
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}

Future<void> _pickStart(WidgetTester tester, int hour, int minute) async {
  await _tap(tester, ManualWorkoutKeys.start);
  await _ok(tester);
  await tester.tap(find.byIcon(Icons.keyboard_outlined));
  await tester.pumpAndSettle();
  final fields = find.descendant(
    of: find.byType(TimePickerDialog),
    matching: find.byType(TextField),
  );
  await tester.enterText(fields.at(0), '$hour');
  await tester.enterText(fields.at(1), '$minute');
  await _ok(tester);
}

Future<void> _fill(
  WidgetTester tester, {
  required int hour,
  required int minute,
  String duration = '45',
  String distance = '',
  String note = '',
}) async {
  await _pickStart(tester, hour, minute);
  await _enter(tester, ManualWorkoutKeys.duration, duration);
  if (distance.isNotEmpty) {
    await _enter(tester, ManualWorkoutKeys.distance, distance);
  }
  if (note.isNotEmpty) await _enter(tester, ManualWorkoutKeys.note, note);
}

String? _errorText(WidgetTester tester) {
  final texts = find.descendant(
    of: find.byKey(ManualWorkoutKeys.error),
    matching: find.byType(Text),
    matchRoot: true,
  );
  if (texts.evaluate().isEmpty) return null;
  return tester.widget<Text>(texts.first).data;
}

WorkoutListItem _existing() => WorkoutListItem(
  id: 9,
  type: WorkoutType.walking,
  start: DateTime(2026, 11, 28, 6),
  end: DateTime(2026, 11, 28, 7),
  utcOffset: DateTime(2026, 11, 28, 6).timeZoneOffset,
  elapsed: const Duration(hours: 1),
);

void main() {
  for (final c in layoutMatrix()) {
    group('criterion 7: the form at $c', () {
      testWidgets('shows every field and the save button', (tester) async {
        await _pump(tester, _Store(), c);

        for (final key in [
          ManualWorkoutKeys.type,
          ManualWorkoutKeys.start,
          ManualWorkoutKeys.duration,
          ManualWorkoutKeys.distance,
          ManualWorkoutKeys.note,
          ManualWorkoutKeys.save,
        ]) {
          expect(find.byKey(key), findsOneWidget);
        }
        expect(find.byKey(ManualWorkoutKeys.error), findsNothing);
      });

      testWidgets('saves a valid entry and closes', (tester) async {
        final store = _Store();
        await _pump(tester, store, c);

        await _fill(
          tester,
          hour: 6,
          minute: 30,
          distance: '5',
          note: 'Easy lap',
        );
        await _tap(tester, ManualWorkoutKeys.save);

        expect(store.saved, hasLength(1));
        final (draft, weightKg) = store.saved.single;
        expect(draft.start, DateTime(2026, 11, 28, 6, 30));
        expect(draft.duration, const Duration(minutes: 45));
        expect(draft.distanceMeters, closeTo(5000, 1e-6));
        expect(draft.note, 'Easy lap');
        expect(weightKg, 70);
        expect(find.byType(ManualWorkoutSheet), findsNothing);
      });

      testWidgets('a future start shows an error and saves nothing', (
        tester,
      ) async {
        final store = _Store();
        await _pump(tester, store, c);

        await _fill(tester, hour: 10, minute: 30);
        await _tap(tester, ManualWorkoutKeys.save);

        expect(store.saved, isEmpty);
        expect(find.byType(ManualWorkoutSheet), findsOneWidget);
        expect(_errorText(tester), isNotEmpty);
      });
    });
  }

  final c = layoutMatrix().first;

  group('criterion 7: error paths', () {
    testWidgets('an entry that overlaps a workout is refused', (tester) async {
      final store = _Store(existing: [_existing()]);
      await _pump(tester, store, c);

      await _fill(tester, hour: 6, minute: 30);
      await _tap(tester, ManualWorkoutKeys.save);

      expect(store.saved, isEmpty);
      expect(_errorText(tester), isNotEmpty);
    });

    testWidgets('a zero distance is refused, an empty one is saved as null', (
      tester,
    ) async {
      final store = _Store();
      await _pump(tester, store, c);
      await _fill(tester, hour: 6, minute: 30, distance: '0');

      await _tap(tester, ManualWorkoutKeys.save);

      expect(store.saved, isEmpty);
      expect(_errorText(tester), isNotEmpty);

      await _enter(tester, ManualWorkoutKeys.distance, '');
      await _tap(tester, ManualWorkoutKeys.save);

      expect(store.saved.single.$1.distanceMeters, isNull);
    });

    testWidgets('a note over 500 characters is refused', (tester) async {
      final store = _Store();
      await _pump(tester, store, c);

      await _fill(tester, hour: 6, minute: 30, note: 'a' * 501);
      await _tap(tester, ManualWorkoutKeys.save);

      expect(store.saved, isEmpty);
      expect(_errorText(tester), isNotEmpty);
    });

    testWidgets('a failed history read shows an error and keeps Save on', (
      tester,
    ) async {
      final store = _Store(failReads: true);
      await _pump(tester, store, c);

      await _fill(tester, hour: 6, minute: 30);
      await _tap(tester, ManualWorkoutKeys.save);

      expect(store.saved, isEmpty);
      expect(_errorText(tester), isNotEmpty);
      final save = tester.widget<ActionButton>(
        find.byKey(ManualWorkoutKeys.save),
      );
      expect(save.onPressed, isNotNull);
    });

    testWidgets('a zero duration is refused', (tester) async {
      final store = _Store();
      await _pump(tester, store, c);

      await _fill(tester, hour: 6, minute: 30, duration: '0');
      await _tap(tester, ManualWorkoutKeys.save);

      expect(store.saved, isEmpty);
      expect(_errorText(tester), isNotEmpty);
    });

    testWidgets('the errors for different causes read differently', (
      tester,
    ) async {
      final store = _Store(existing: [_existing()]);
      await _pump(tester, store, c);
      await _fill(tester, hour: 10, minute: 30);
      await _tap(tester, ManualWorkoutKeys.save);
      final future = _errorText(tester);

      await _pickStart(tester, 6, 30);
      await _tap(tester, ManualWorkoutKeys.save);
      final overlap = _errorText(tester);

      expect(future, isNotEmpty);
      expect(overlap, isNotEmpty);
      expect(overlap, isNot(future));
    });
  });

  group('review focus 3: a distance in miles is stored in meters', () {
    testWidgets('3.1 mi becomes 4988.97 m', (tester) async {
      final store = _Store();
      await _pump(tester, store, c, units: UnitSystem.imperial);

      await _fill(tester, hour: 6, minute: 30, distance: '3.1');
      await _tap(tester, ManualWorkoutKeys.save);

      expect(store.saved.single.$1.distanceMeters, closeTo(4988.97, 0.5));
    });
  });
}
