import 'package:flutter_test/flutter_test.dart';
import 'package:open_ring/features/workout/domain/manual_workout.dart';
import 'package:open_ring/features/workout/domain/workout_type.dart';

final now = DateTime.utc(2026, 11, 28, 12);
final start = DateTime.utc(2026, 11, 28, 9);

typedef Interval = ({DateTime start, DateTime end});

ManualWorkoutDraft draft({
  DateTime? at,
  Duration duration = const Duration(minutes: 45),
  double? distanceMeters,
  String? note,
}) => ManualWorkoutDraft(
  type: WorkoutType.running,
  start: at ?? start,
  duration: duration,
  distanceMeters: distanceMeters,
  note: note,
);

List<ManualWorkoutError> validate(
  ManualWorkoutDraft value, {
  List<Interval> existing = const [],
}) => validateManualWorkout(value, now: now, existing: existing);

void main() {
  group('criterion 3: validateManualWorkout', () {
    test('a valid draft returns no error', () {
      expect(validate(draft()), isEmpty);
    });

    test('a valid draft with distance and note returns no error', () {
      expect(validate(draft(distanceMeters: 5000, note: 'Easy lap')), isEmpty);
    });

    test('a duration under one minute is tooShort', () {
      expect(validate(draft(duration: const Duration(seconds: 59))), [
        ManualWorkoutError.tooShort,
      ]);
    });

    test('a zero duration is tooShort', () {
      expect(
        validate(draft(duration: Duration.zero)),
        contains(ManualWorkoutError.tooShort),
      );
    });

    test('exactly one minute is accepted', () {
      expect(validate(draft(duration: const Duration(minutes: 1))), isEmpty);
    });

    test('exactly 24 hours is accepted', () {
      final day = draft(
        at: now.subtract(const Duration(hours: 24)),
        duration: const Duration(hours: 24),
      );

      expect(validate(day), isEmpty);
    });

    test('24 hours and one second is tooLong', () {
      final long = draft(
        at: now.subtract(const Duration(days: 2)),
        duration: const Duration(hours: 24, seconds: 1),
      );

      expect(validate(long), [ManualWorkoutError.tooLong]);
    });

    test('an end exactly at now is accepted', () {
      final ends = draft(at: now.subtract(const Duration(minutes: 45)));

      expect(validate(ends), isEmpty);
    });

    test('an end one millisecond after now is future', () {
      final late = draft(
        at: now
            .subtract(const Duration(minutes: 45))
            .add(const Duration(milliseconds: 1)),
      );

      expect(validate(late), [ManualWorkoutError.future]);
    });

    test('a start after now is future', () {
      final ahead = draft(at: now.add(const Duration(hours: 1)));

      expect(validate(ahead), [ManualWorkoutError.future]);
    });

    test('a zero distance is distanceRange', () {
      expect(validate(draft(distanceMeters: 0)), [
        ManualWorkoutError.distanceRange,
      ]);
    });

    test('a distance that is not a number is distanceRange', () {
      expect(validate(draft(distanceMeters: double.nan)), [
        ManualWorkoutError.distanceRange,
      ]);
    });

    test('a negative distance is distanceRange', () {
      expect(validate(draft(distanceMeters: -1)), [
        ManualWorkoutError.distanceRange,
      ]);
    });

    test('1000 km is accepted and just over is distanceRange', () {
      expect(validate(draft(distanceMeters: 1000000)), isEmpty);
      expect(validate(draft(distanceMeters: 1000000.5)), [
        ManualWorkoutError.distanceRange,
      ]);
    });

    test('a 500 character note is accepted and 501 is noteTooLong', () {
      expect(validate(draft(note: 'a' * 500)), isEmpty);
      expect(validate(draft(note: 'a' * 501)), [
        ManualWorkoutError.noteTooLong,
      ]);
    });

    test('an interval inside the draft is overlaps', () {
      final existing = [
        (
          start: start.add(const Duration(minutes: 10)),
          end: start.add(const Duration(minutes: 20)),
        ),
      ];

      expect(validate(draft(), existing: existing), [
        ManualWorkoutError.overlaps,
      ]);
    });

    test('an interval that covers the draft is overlaps', () {
      final existing = [
        (
          start: start.subtract(const Duration(hours: 1)),
          end: start.add(const Duration(hours: 3)),
        ),
      ];

      expect(validate(draft(), existing: existing), [
        ManualWorkoutError.overlaps,
      ]);
    });

    test('one millisecond of overlap at either side is overlaps', () {
      final end = start.add(const Duration(minutes: 45));
      final before = (
        start: start.subtract(const Duration(hours: 1)),
        end: start.add(const Duration(milliseconds: 1)),
      );
      final after = (
        start: end.subtract(const Duration(milliseconds: 1)),
        end: end.add(const Duration(hours: 1)),
      );

      expect(validate(draft(), existing: [before]), [
        ManualWorkoutError.overlaps,
      ]);
      expect(validate(draft(), existing: [after]), [
        ManualWorkoutError.overlaps,
      ]);
    });

    test('intervals that only touch the draft are accepted', () {
      final end = start.add(const Duration(minutes: 45));
      final before = (
        start: start.subtract(const Duration(hours: 1)),
        end: start,
      );
      final after = (start: end, end: end.add(const Duration(hours: 1)));

      expect(validate(draft(), existing: [before, after]), isEmpty);
    });

    test('several failures are all returned', () {
      final bad = draft(
        at: now.add(const Duration(hours: 1)),
        duration: Duration.zero,
        distanceMeters: -5,
        note: 'a' * 501,
      );

      expect(
        validate(bad),
        unorderedEquals([
          ManualWorkoutError.tooShort,
          ManualWorkoutError.future,
          ManualWorkoutError.distanceRange,
          ManualWorkoutError.noteTooLong,
        ]),
      );
    });
  });
}
