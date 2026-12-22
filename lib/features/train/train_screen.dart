import 'package:engine/engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/daily_repository.dart';
import '../../data/database.dart';
import '../../data/engine_bridge.dart';
import '../../data/settings.dart';
import '../../shared/dots.dart';
import '../../shared/theme.dart';
import '../../shared/widgets.dart';
import '../../shared/format.dart';
import '../settings/plan_screen.dart';
import 'plan.dart';
import 'session_screen.dart';

/// The suggested workout: the one due today on a training day, else the one
/// due on the next training day (decision #45).
TrainingDay suggestedDay(Settings settings, DateTime now, Session? last) {
  final lastDay = last == null
      ? null
      : TrainingDay.values.byName(last.plannedDay);
  final d = settings.nextTrainingDate(now) ?? now;
  return settings.plannedOn(d, lastDone: lastDay) ??
      settings.nextAfter(lastDay);
}

/// Train tab: the active session, or a day picker with a preview and Start.
class TrainScreen extends ConsumerWidget {
  const TrainScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final active = ref.watch(activeSessionProvider);
    return active.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: Center(child: Text('$e'))),
      data: (s) => s == null
          ? const _DayPicker()
          : SessionScreen(key: ValueKey(s.id), session: s),
    );
  }
}

class _DayPicker extends ConsumerStatefulWidget {
  const _DayPicker();

  @override
  ConsumerState<_DayPicker> createState() => _DayPickerState();
}

class _DayPickerState extends ConsumerState<_DayPicker> {
  TrainingDay? picked;

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider).value;
    final r = ref.watch(replayProvider).value;
    final all = ref.watch(exercisesProvider).value;
    final last = ref.watch(lastFinishedProvider).value;
    final now = ref.read(clockProvider)();
    if (settings == null || r == null || all == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final due = suggestedDay(settings, now, last);
    final day = picked ?? due;
    final next = settings.nextTrainingDate(now);
    final today = localDay(now);
    final deload = r.engine.isDeloadWeek(today);
    final exs = dayExercises(all, day.name);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Train'),
        actions: [
          IconButton(
            key: const ValueKey('weeklyPlan'),
            tooltip: 'Weekly plan',
            icon: const Icon(Icons.calendar_month_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => const WeeklyPlanScreen()),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        children: [
          // Which workout is due and when (decision #45).
          Text(
            next == null
                ? 'Next: ${dayNames[due]}'
                : 'Due ${dueWhen(now, next)}: ${dayNames[due]}',
            key: const ValueKey('dueLine'),
            style: kLabelStyle.copyWith(fontSize: 12),
          ),
          const SizedBox(height: kGapS),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(dayNames[day]!.toUpperCase(), style: numberStyle(44)),
          ),
          const SizedBox(height: kGapM),
          Wrap(
            spacing: kGapS,
            runSpacing: kGapS,
            children: [
              for (final d in settings.rotation)
                ChoiceChip(
                  key: ValueKey('day-${d.name}'),
                  label: Text(dayNames[d]!),
                  selected: d == day,
                  onSelected: (_) => setState(() => picked = d),
                ),
            ],
          ),
          if (deload)
            const Padding(
              padding: EdgeInsets.only(top: 12),
              child: Chip(
                avatar: Icon(Icons.battery_charging_full),
                label: Text('Deload week'),
              ),
            ),
          const SizedBox(height: kGapM),
          // The workout's exercises as tiles, in order.
          for (final e in exs)
            Builder(
              builder: (context) {
                final def = r.defs[e.id]!;
                final p = r.engine.prescribe(e.id, today, deload: deload);
                final theme = Theme.of(context);
                return Padding(
                  padding: const EdgeInsets.only(bottom: kGapS),
                  child: Tile(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          def.name.toUpperCase(),
                          style: kLabelStyle.copyWith(
                            fontSize: 13,
                            color: kWhite,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          prescriptionLine(def, p),
                          style: theme.textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          p.reason.text,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: kGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(kPage, 8, kPage, 12),
          child: FilledButton.icon(
            key: const ValueKey('start'),
            onPressed: () => _start(day, settings, deload),
            icon: const Icon(Icons.play_arrow),
            label: Text('START ${dayNames[day]!.toUpperCase()}'),
          ),
        ),
      ),
    );
  }

  Future<void> _start(TrainingDay day, Settings settings, bool deload) async {
    // Pre-fill "Last meal?" from the Meal-now log (spec 04 §4.3).
    final now = ref.read(clockProvider)();
    final meal = await ref.read(dailyRepositoryProvider).lastMealBefore(now);
    if (!mounted) return;
    final answers = await showModalBottomSheet<_StartAnswers>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => _StartSheet(
        defaultGym: settings.defaultGym,
        meal: meal == null ? null : lastMealBucket(meal.at, now),
        size: meal?.size,
      ),
    );
    if (answers == null) return;
    await ref
        .read(repositoryProvider)
        .startSession(
          day: day,
          settings: settings,
          isDeload: deload,
          gym: answers.gym.isEmpty ? null : answers.gym,
          lastMeal: answers.lastMeal,
          lastMealSize: answers.lastMealSize,
        );
  }
}

class _StartAnswers {
  const _StartAnswers(this.lastMeal, this.lastMealSize, this.gym);
  final String? lastMeal;
  final String? lastMealSize;
  final String gym;
}

const lastMealOptions = {
  'fasted': 'Fasted',
  '<1h': '<1 h',
  '1-2h': '1–2 h',
  '2-3h': '2–3 h',
  '3h+': '3 h+',
};

/// Session start: "Last meal?" and gym, then Start (spec 04 §4.3).
class _StartSheet extends StatefulWidget {
  const _StartSheet({required this.defaultGym, this.meal, this.size});
  final String defaultGym;

  /// Pre-filled from the last logged meal or snack.
  final String? meal;
  final String? size;

  @override
  State<_StartSheet> createState() => _StartSheetState();
}

class _StartSheetState extends State<_StartSheet> {
  late String? meal = widget.meal;
  late String? size = widget.size;
  late final gym = TextEditingController(text: widget.defaultGym);

  @override
  void dispose() {
    gym.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: EdgeInsets.fromLTRB(
        kPage,
        0,
        kPage,
        kPage + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ChoiceRow<String>(
            label: 'Last meal?',
            keyPrefix: 'meal',
            options: lastMealOptions,
            selected: meal,
            onSelected: (v) => setState(() => meal = v),
          ),
          const SizedBox(height: kGapL - kGapS),
          if (meal != null && meal != 'fasted')
            ChoiceRow<String>(
              label: 'Size',
              options: const {'snack': 'Snack', 'meal': 'Meal'},
              selected: size,
              onSelected: (v) => setState(() => size = v),
            ),
          const SizedBox(height: kGapL - kGapS),
          TextField(
            controller: gym,
            decoration: const InputDecoration(labelText: 'Gym'),
          ),
          const SizedBox(height: kGapL - kGapS),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              key: const ValueKey('startConfirm'),
              onPressed: () => Navigator.pop(
                context,
                _StartAnswers(
                  meal,
                  meal == 'fasted' ? null : size,
                  gym.text.trim(),
                ),
              ),
              child: const Text('Start'),
            ),
          ),
        ],
      ),
    ),
  );
}
