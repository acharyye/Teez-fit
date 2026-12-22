import 'package:engine/engine.dart' show CarryCalibration;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/engine_bridge.dart';
import '../../data/periodic.dart';
import '../../data/periodic_repository.dart' show carryExerciseId;
import '../../shared/dots.dart';
import '../../shared/theme.dart';
import '../../shared/widgets.dart';
import '../body/measurements.dart';
import '../body/photos.dart';

/// Periodic tasks (spec 04 §4.1): shown when due; each item opens its form
/// or can be put off until next Sunday ("Not now", no guilt).
class PeriodicCard extends ConsumerWidget {
  const PeriodicCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(periodicStateProvider).value;
    if (state == null) return const SizedBox.shrink();
    final now = ref.read(clockProvider)();
    final due = state.dueOn(now);
    if (due.isEmpty) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final repo = ref.read(periodicRepositoryProvider);

    void open(Widget page) =>
        Navigator.push(context, MaterialPageRoute<void>(builder: (_) => page));

    Widget item(
      PeriodicTask t,
      String title,
      String text, {
      String? action,
      VoidCallback? onAction,
      String later = 'Not now',
    }) => Padding(
      key: ValueKey('periodic-${t.name}'),
      padding: const EdgeInsets.only(top: kGapM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleMedium),
          const SizedBox(height: 2),
          Text(text, style: theme.textTheme.bodyMedium),
          const SizedBox(height: kGapS),
          Wrap(
            spacing: kGapS,
            runSpacing: kGapS,
            children: [
              if (action != null)
                FilledButton(
                  key: ValueKey('periodicGo-${t.name}'),
                  onPressed: onAction,
                  child: Text(action),
                ),
              OutlinedButton(
                key: ValueKey('periodicLater-${t.name}'),
                onPressed: () => repo.snooze(t),
                child: Text(later),
              ),
            ],
          ),
        ],
      ),
    );

    final amrapNow = state.amrapWeekOn(now);
    return Card(
      key: const ValueKey('periodicCard'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TileLabel('Periodic tasks'),
            for (final t in due)
              switch (t) {
                PeriodicTask.measurements => item(
                  t,
                  'Measurements',
                  'Every 2 weeks: waist, chest, arm, thigh.',
                  action: 'Measure',
                  onAction: () => open(const MeasurementsScreen()),
                ),
                PeriodicTask.photos => item(
                  t,
                  'Progress photos',
                  'Monthly: front, side, back. Same light and pose.',
                  action: 'Take photos',
                  onAction: () => open(const PhotosScreen()),
                ),
                PeriodicTask.amrapWeek => item(
                  t,
                  amrapNow ? 'AMRAP week' : 'AMRAP week from tomorrow',
                  'The last set of each main lift goes to failure. '
                  'Predict your RIR before the set.',
                  later: 'Got it',
                ),
                PeriodicTask.carryCalibration => item(
                  t,
                  'Carry calibration',
                  'Once: carry two loads to grip failure, full rest in '
                      'between (for example 20 and 28 kg).',
                  action: 'Enter result',
                  onAction: () => open(const CarryCalibrationScreen()),
                ),
              },
          ],
        ),
      ),
    );
  }
}

/// The carry calibration test (spec 01 §10.3): two loads, each carried to
/// grip failure. Sets the carry exponent b for the engine.
class CarryCalibrationScreen extends ConsumerStatefulWidget {
  const CarryCalibrationScreen({super.key});

  @override
  ConsumerState<CarryCalibrationScreen> createState() =>
      _CarryCalibrationScreenState();
}

class _CarryCalibrationScreenState
    extends ConsumerState<CarryCalibrationScreen> {
  double w1 = 20, w2 = 28;
  int t1 = 60, t2 = 40;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final valid = w2 > w1 && t1 > t2;
    Widget block(String label, Widget child) => Padding(
      padding: const EdgeInsets.only(top: kGapL),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.titleMedium),
          const SizedBox(height: kGapM),
          child,
        ],
      ),
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Carry calibration')),
      body: SingleChildScrollView(
        padding: screenPadding(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Load per hand. Carry each load until your grip fails; rest '
              'fully in between.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            block(
              'Lighter load',
              NumberStepper(
                keyPrefix: 'w1',
                value: w1,
                step: 2,
                min: 2,
                max: 100,
                format: (v) => '${kg(v)} kg',
                onChanged: (v) => setState(() => w1 = v.toDouble()),
              ),
            ),
            block(
              'Time with the lighter load',
              NumberStepper(
                keyPrefix: 't1',
                value: t1,
                step: 5,
                min: 5,
                max: 600,
                format: (v) => '$v s',
                onChanged: (v) => setState(() => t1 = v.toInt()),
              ),
            ),
            block(
              'Heavier load',
              NumberStepper(
                keyPrefix: 'w2',
                value: w2,
                step: 2,
                min: 2,
                max: 100,
                format: (v) => '${kg(v)} kg',
                onChanged: (v) => setState(() => w2 = v.toDouble()),
              ),
            ),
            block(
              'Time with the heavier load',
              NumberStepper(
                keyPrefix: 't2',
                value: t2,
                step: 5,
                min: 5,
                max: 600,
                format: (v) => '$v s',
                onChanged: (v) => setState(() => t2 = v.toInt()),
              ),
            ),
            const SizedBox(height: kGapM),
            Text(
              valid
                  ? 'Exponent b = ${carryExponentText(w1, t1, w2, t2)}'
                  : 'The heavier load needs the shorter time.',
              key: const ValueKey('carryB'),
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: kGapL),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                key: const ValueKey('carrySave'),
                onPressed: valid ? _save : null,
                child: const Text('Save'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _save() async {
    final db = ref.read(databaseProvider);
    await ref
        .read(periodicRepositoryProvider)
        .saveCarryCalibration(load1Kg: w1, time1S: t1, load2Kg: w2, time2S: t2);
    // The stored outputs carry b; refresh them now rather than after the
    // next session.
    await recomputeOutputs(db, await db.loadSettings());
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Carry calibration saved')));
    Navigator.pop(context);
  }
}

/// b of a carry test, as shown before saving (spec 01 §10.3).
String carryExponentText(double w1, int t1, double w2, int t2) =>
    CarryCalibration(
      day: 0,
      exerciseId: carryExerciseId,
      w1: w1,
      t1: t1.toDouble(),
      w2: w2,
      t2: t2.toDouble(),
    ).exponent().toStringAsFixed(2);
