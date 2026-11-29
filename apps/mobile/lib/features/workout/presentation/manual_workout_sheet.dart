import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:open_ring/app/theme/app_colors.dart';
import 'package:open_ring/core/clock/clock.dart';
import 'package:open_ring/core/widgets/metric_card.dart';
import 'package:open_ring/core/widgets/state_views.dart';
import 'package:open_ring/features/settings/application/unit_format.dart';
import 'package:open_ring/features/settings/application/user_profile_providers.dart';
import 'package:open_ring/features/workout/application/workout_controller.dart';
import 'package:open_ring/features/workout/application/workout_history_providers.dart';
import 'package:open_ring/features/workout/domain/manual_workout.dart';
import 'package:open_ring/features/workout/domain/workout_type.dart';
import 'package:open_ring/features/workout/presentation/workout_labels.dart';

abstract final class ManualWorkoutKeys {
  static const type = Key('manual_workout_type');
  static const start = Key('manual_workout_start');
  static const duration = Key('manual_workout_duration');
  static const distance = Key('manual_workout_distance');
  static const note = Key('manual_workout_note');
  static const error = Key('manual_workout_error');
  static const save = Key('manual_workout_save');
}

const _earliestYearsBack = 10;
const _pickerMaxTextScale = 1.3;

Future<void> showManualWorkoutSheet(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: AppColors.of(context).surface,
      builder: (context) => const SafeArea(child: ManualWorkoutSheet()),
    );

// The Material pickers lay out in a fixed height and overflow above this scale.
Widget _clampedPicker(BuildContext context, Widget? child) =>
    MediaQuery.withClampedTextScaling(
      maxScaleFactor: _pickerMaxTextScale,
      child: child ?? const SizedBox.shrink(),
    );

double? _parsed(String text) {
  final trimmed = text.trim();
  if (trimmed.isEmpty) return null;
  return double.tryParse(trimmed.replaceAll(',', '.')) ?? double.nan;
}

class ManualWorkoutSheet extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<ManualWorkoutSheet> createState() => _ManualWorkoutSheetState();
}

class _ManualWorkoutSheetState extends ConsumerState<ManualWorkoutSheet> {
  final _duration = TextEditingController();
  final _distance = TextEditingController();
  final _note = TextEditingController();
  WorkoutType _type = WorkoutType.running;
  DateTime? _start;
  String? _error;
  bool _saving = false;

  @override
  void dispose() {
    _duration.dispose();
    _distance.dispose();
    _note.dispose();
    super.dispose();
  }

  DateTime _defaultStart() {
    final hourAgo = ref
        .read(clockProvider)()
        .subtract(const Duration(hours: 1));
    return DateTime(
      hourAgo.year,
      hourAgo.month,
      hourAgo.day,
      hourAgo.hour,
      hourAgo.minute,
    );
  }

  Future<void> _pickStart() async {
    final now = ref.read(clockProvider)();
    final current = _start ?? _defaultStart();
    final day = await showDatePicker(
      context: context,
      initialDate: current,
      firstDate: DateTime(now.year - _earliestYearsBack),
      lastDate: now,
      builder: _clampedPicker,
    );
    if (day == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(current),
      builder: _clampedPicker,
    );
    if (time == null || !mounted) return;
    setState(() {
      _start = DateTime(day.year, day.month, day.day, time.hour, time.minute);
      _error = null;
    });
  }

  void _fail(String message) => setState(() {
    _error = message;
    _saving = false;
  });

  ManualWorkoutDraft _draft(UnitFormat units) {
    final minutes = _parsed(_duration.text);
    final distance = _parsed(_distance.text);
    final note = _note.text.trim();
    return ManualWorkoutDraft(
      type: _type,
      start: _start ?? _defaultStart(),
      duration: minutes == null || !minutes.isFinite
          ? Duration.zero
          : Duration(seconds: (minutes * 60).round()),
      distanceMeters: distance == null
          ? null
          : distance * units.distanceUnitMeters,
      note: note.isEmpty ? null : note,
    );
  }

  Future<void> _save(UnitFormat units) async {
    if (_saving) return;
    final draft = _draft(units);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    setState(() => _saving = true);
    final errors = await _validate(draft);
    if (!mounted) return;
    if (errors.isNotEmpty) {
      _fail(_message(units, errors.first));
      return;
    }
    final saved = await _store(draft);
    if (!mounted) return;
    if (!saved) {
      _fail(units.l10n.workoutManualSaveFailed);
      return;
    }
    navigator.pop();
    messenger.showSnackBar(
      SnackBar(content: Text(units.l10n.workoutManualSaved)),
    );
  }

  Future<List<ManualWorkoutError>> _validate(ManualWorkoutDraft draft) async {
    final existing = await ref
        .read(workoutHistoryReaderProvider)
        .intersecting(from: draft.start, to: draft.end);
    return validateManualWorkout(
      draft,
      now: ref.read(clockProvider)(),
      existing: [for (final w in existing) (start: w.start, end: w.end)],
    );
  }

  Future<bool> _store(ManualWorkoutDraft draft) async {
    final profile = await ref.read(userProfileStoreProvider).read();
    try {
      await ref
          .read(workoutStoreProvider)
          .saveManual(draft, weightKg: profile?.weightKilograms);
      ref.invalidate(recentWorkoutsProvider);
      return true;
    } on Exception {
      return false;
    }
  }

  String _message(UnitFormat units, ManualWorkoutError error) {
    final l10n = units.l10n;
    final whole = units.format.integer;
    return switch (error) {
      ManualWorkoutError.tooShort => l10n.workoutManualErrorTooShort,
      ManualWorkoutError.tooLong => l10n.workoutManualErrorTooLong,
      ManualWorkoutError.future => l10n.workoutManualErrorFuture,
      ManualWorkoutError.overlaps => l10n.workoutManualErrorOverlaps,
      ManualWorkoutError.distanceRange => l10n.workoutManualErrorDistance(
        '${whole(units.distanceIn(manualWorkoutMaxDistanceMeters).floor())} '
        '${units.distanceUnit}',
      ),
      ManualWorkoutError.noteTooLong => l10n.workoutManualErrorNote(
        whole(manualWorkoutMaxNoteLength),
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    final units = UnitFormat.of(context, ref);
    final l10n = units.l10n;
    final start = _start ?? _defaultStart();
    final error = _error;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        24,
        0,
        24,
        24 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(
              l10n.workoutManualTitle,
              style: theme.textTheme.titleLarge,
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<WorkoutType>(
            key: ManualWorkoutKeys.type,
            initialValue: _type,
            isExpanded: true,
            decoration: InputDecoration(labelText: l10n.workoutManualType),
            items: [
              for (final type in WorkoutType.values)
                DropdownMenuItem(value: type, child: Text(type.label(l10n))),
            ],
            onChanged: (type) => setState(() {
              _type = type ?? _type;
              _error = null;
            }),
          ),
          ListTile(
            key: ManualWorkoutKeys.start,
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.workoutManualStart),
            subtitle: Text(
              units.format.dayAndClock(start, start.timeZoneOffset),
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: _pickStart,
          ),
          _NumberField(
            key: ManualWorkoutKeys.duration,
            controller: _duration,
            label: l10n.workoutManualDuration,
            unit: l10n.workoutManualMinutes,
          ),
          const SizedBox(height: 12),
          _NumberField(
            key: ManualWorkoutKeys.distance,
            controller: _distance,
            label: l10n.workoutManualDistance,
            unit: units.distanceUnit,
          ),
          const SizedBox(height: 12),
          TextField(
            key: ManualWorkoutKeys.note,
            controller: _note,
            minLines: 1,
            maxLines: 4,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(labelText: l10n.workoutManualNote),
          ),
          if (error != null) ...[
            const SizedBox(height: 8),
            Semantics(
              liveRegion: true,
              child: CaptionText(
                key: ManualWorkoutKeys.error,
                error,
                color: colors.heart,
              ),
            ),
          ],
          const SizedBox(height: 16),
          ActionButton(
            key: ManualWorkoutKeys.save,
            label: l10n.workoutSave,
            onPressed: _saving ? null : () => _save(units),
          ),
        ],
      ),
    );
  }
}

class _NumberField extends StatelessWidget {
  const new({
    required this.controller,
    required this.label,
    required this.unit,
    super.key,
  });

  static const _maxLength = 6;

  final TextEditingController controller;
  final String label;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp('[0-9.,]')),
        LengthLimitingTextInputFormatter(_maxLength),
      ],
      decoration: InputDecoration(labelText: label, suffixText: unit),
    );
  }
}
