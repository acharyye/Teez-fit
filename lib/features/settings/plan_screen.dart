import 'package:engine/engine.dart' show TrainingDay;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/settings.dart';
import '../../shared/format.dart';
import '../../shared/theme.dart';
import '../train/plan.dart' show dayNames;
import 'daily_settings.dart' show weekdayNames;

const _weekdayFull = {
  DateTime.monday: 'Monday',
  DateTime.tuesday: 'Tuesday',
  DateTime.wednesday: 'Wednesday',
  DateTime.thursday: 'Thursday',
  DateTime.friday: 'Friday',
  DateTime.saturday: 'Saturday',
  DateTime.sunday: 'Sunday',
};

/// Weekly plan (owner, 24 Nov; decision #45). Until the rotation starts
/// (calibration week 1 and before) each workout is set to a weekday, which
/// also sets the order. From then the order is locked and only the training
/// weekdays can change; the app gives the next workout in the order on each
/// training day.
class WeeklyPlanScreen extends ConsumerWidget {
  const WeeklyPlanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider).value;
    final last = ref.watch(lastFinishedProvider);
    if (s == null || !last.hasValue) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final now = ref.read(clockProvider)();
    final theme = Theme.of(context);
    final db = ref.read(databaseProvider);
    final rotates = s.rotatesOn(now);
    final start = DateTime.parse(s.rotationStart);
    final weekEnd = DateTime(start.year, start.month, start.day - 1);
    final lastDay = last.value == null
        ? null
        : TrainingDay.values.byName(last.value!.plannedDay);

    // The order as week 1 runs it: from the calibration start's weekday.
    final first = DateTime.parse(s.phases.calibrationStart).weekday;
    final days = [for (var i = 0; i < 7; i++) (first - 1 + i) % 7 + 1];
    final order = [
      for (final d in days)
        if (s.schedule[d] != null) s.schedule[d]!,
    ];
    final orderText = order.map((d) => dayNames[d]).join(' → ');

    final next = s.nextTrainingDate(now);
    final due = next == null ? null : s.plannedOn(next, lastDone: lastDay);

    return Scaffold(
      appBar: AppBar(title: const Text('Weekly plan')),
      body: ListView(
        padding: screenPadding(context),
        children: [
          if (!rotates) ...[
            Text(
              'Calibration week 1 (to ${shortDate(weekEnd)}): tap a day to '
              'choose its workout. Picking a workout that is on another day '
              'swaps the two.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: kGapS),
            for (final d in days)
              ListTile(
                key: ValueKey('planDay-$d'),
                contentPadding: EdgeInsets.zero,
                title: Text(_weekdayFull[d]!),
                trailing: Text(
                  s.schedule[d] == null ? 'Rest' : dayNames[s.schedule[d]]!,
                  style: s.schedule[d] == null
                      ? theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        )
                      : theme.textTheme.titleMedium,
                ),
                onTap: () async {
                  final w = await _pickWorkout(context, s.schedule, d);
                  if (w != null) {
                    await db.saveSettings(
                      s.copyWith(schedule: assignWorkout(s.schedule, d, w)),
                    );
                  }
                },
              ),
            const SizedBox(height: kGapM),
            Text('Order', style: theme.textTheme.titleMedium),
            Text(orderText, key: const ValueKey('planOrder')),
            const SizedBox(height: kGapS),
            Text(
              'From ${shortDate(start)} the order is kept and each training '
              'day gets the next workout in it. A missed workout moves to '
              'the next training day.',
              style: theme.textTheme.bodySmall,
            ),
          ] else ...[
            if (due != null)
              Text(
                'Next: ${dayNames[due]} ${dueWhen(now, next!)}',
                key: const ValueKey('planNext'),
                style: theme.textTheme.titleLarge,
              ),
            const SizedBox(height: kGapM),
            Text('Order', style: theme.textTheme.titleMedium),
            Text(orderText, key: const ValueKey('planOrder')),
            Text(
              'Locked after calibration week 1, so every workout keeps its '
              'place in the data.',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: kGapL),
            Text('Training days', style: theme.textTheme.titleMedium),
            const SizedBox(height: kGapS),
            Wrap(
              spacing: kGapS,
              runSpacing: kGapS,
              children: [
                for (var d = 1; d <= 7; d++)
                  FilterChip(
                    key: ValueKey('trainingDay-$d'),
                    label: Text(weekdayNames[d]!),
                    selected: s.trainingDays.contains(d),
                    onSelected: (on) {
                      final set = {...s.trainingDays};
                      on ? set.add(d) : set.remove(d);
                      if (set.isEmpty) return; // at least one day
                      db.saveSettings(
                        s.copyWith(trainingWeekdays: set.toList()..sort()),
                      );
                    },
                  ),
              ],
            ),
            const SizedBox(height: kGapS),
            Text(
              s.trainingDays.length == order.length
                  ? 'Each workout comes once a week.'
                  : '${s.trainingDays.length} training days for '
                        '${order.length} workouts: each workout comes about '
                        'every ${(7 * order.length / s.trainingDays.length).round()} '
                        'days.',
              key: const ValueKey('planNote'),
              style: theme.textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }

  Future<TrainingDay?> _pickWorkout(
    BuildContext context,
    Map<int, TrainingDay> plan,
    int weekday,
  ) => showModalBottomSheet<TrainingDay>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) {
      final on = {for (final e in plan.entries) e.value: e.key};
      final current = plan[weekday];
      return SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: kPage),
                child: Text(
                  'Workout on ${_weekdayFull[weekday]}',
                  style: Theme.of(ctx).textTheme.titleMedium,
                ),
              ),
              for (final w in TrainingDay.values.where((d) => !d.retired))
                ListTile(
                  key: ValueKey('planPick-${w.name}'),
                  contentPadding: const EdgeInsets.symmetric(horizontal: kPage),
                  leading: Icon(
                    w == current ? Icons.check : null,
                    color: Theme.of(ctx).colorScheme.primary,
                  ),
                  title: Text(dayNames[w]!),
                  subtitle: Text(
                    w == current
                        ? 'On this day'
                        : on[w] == null
                        ? 'Not planned'
                        : current == null
                        ? 'Moves here from ${weekdayNames[on[w]]}'
                        : 'Swaps with ${weekdayNames[on[w]]}',
                  ),
                  onTap: () => Navigator.pop(ctx, w),
                ),
              if (current != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(kPage, 0, kPage, kPage),
                  child: Text(
                    'To rest on this day, open a rest day and move '
                    '${dayNames[current]} there.',
                    style: Theme.of(ctx).textTheme.bodySmall,
                  ),
                ),
            ],
          ),
        ),
      );
    },
  );
}
