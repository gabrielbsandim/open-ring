import 'package:metrics/metrics.dart';
import 'package:open_ring/features/workout/domain/workout_type.dart';

const manualWorkoutMinDuration = Duration(minutes: 1);
const manualWorkoutMaxDuration = Duration(hours: 24);
const manualWorkoutMaxDistanceMeters = 1000000.0;
const manualWorkoutMaxNoteLength = 500;

final class ManualWorkoutDraft {
  const new({
    required this.type,
    required this.start,
    required this.duration,
    this.distanceMeters,
    this.note,
  });

  final WorkoutType type;
  final DateTime start;
  final Duration duration;
  final double? distanceMeters;
  final String? note;

  DateTime get end => start.add(duration);
}

enum ManualWorkoutError {
  tooShort,
  tooLong,
  future,
  overlaps,
  distanceRange,
  noteTooLong,
}

List<ManualWorkoutError> validateManualWorkout(
  ManualWorkoutDraft draft, {
  required DateTime now,
  required List<({DateTime start, DateTime end})> existing,
}) {
  final distance = draft.distanceMeters;
  final checks = {
    ManualWorkoutError.tooShort: draft.duration < manualWorkoutMinDuration,
    ManualWorkoutError.tooLong: draft.duration > manualWorkoutMaxDuration,
    ManualWorkoutError.future: draft.end.isAfter(now),
    ManualWorkoutError.overlaps: existing.any(
      (other) =>
          draft.start.isBefore(other.end) && other.start.isBefore(draft.end),
    ),
    ManualWorkoutError.distanceRange:
        distance != null &&
        (distance.isNaN ||
            distance <= 0 ||
            distance > manualWorkoutMaxDistanceMeters),
    ManualWorkoutError.noteTooLong:
        (draft.note?.length ?? 0) > manualWorkoutMaxNoteLength,
  };
  return [
    for (final MapEntry(:key, :value) in checks.entries)
      if (value) key,
  ];
}

double? manualWorkoutEnergy(ManualWorkoutDraft draft, {double? weightKg}) {
  if (weightKg == null) return null;
  return workoutEnergy(
    met: draft.type.met,
    kilograms: weightKg,
    elapsed: draft.duration,
  );
}
