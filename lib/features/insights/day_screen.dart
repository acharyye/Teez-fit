import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/daily_repository.dart';
import '../../data/database.dart';
import '../../data/engine_bridge.dart';
import '../../data/settings.dart';
import '../../shared/format.dart';
import '../../shared/theme.dart';
import '../../shared/widgets.dart';

final _intakesProvider = StreamProvider.family<List<SupplementIntake>, String>(
  (ref, date) => ref.watch(dailyRepositoryProvider).watchIntakes(date),
);

const _lowGoodHigh = {1: 'low', 2: 'good', 3: 'high'};

/// One day's check-ins, to add a forgotten one or correct an answer
/// (spec 02 §8). Opened from a day in Insights. Changes to a past day keep
/// the old values in the audit log.
class DayScreen extends ConsumerStatefulWidget {
  const DayScreen({super.key, required this.date});

  /// yyyy-MM-dd
  final String date;

  @override
  ConsumerState<DayScreen> createState() => _DayScreenState();
}

class _DayScreenState extends ConsumerState<DayScreen> {
  bool loaded = false;
  int? energy, mood, stress, sleep, soreness, alcohol;
  String? illness, protein;
  final notTaken = <String>{};
  bool hadMorning = false, hadEvening = false;

  void _load(MorningCheckin? m, EveningCheckin? e, List<SupplementIntake> s) {
    loaded = true;
    hadMorning = m != null;
    hadEvening = e != null;
    energy = m?.energy;
    mood = m?.mood;
    stress = m?.stress;
    sleep = m?.sleepQuality;
    soreness = m?.soreness;
    illness = m?.illness;
    alcohol = m?.alcoholPrevDayUnits;
    protein = e?.proteinTargetHit;
    notTaken.addAll([
      for (final x in s)
        if (!x.taken) x.supplementId,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final morning = ref.watch(morningProvider(widget.date));
    final evening = ref.watch(eveningProvider(widget.date));
    final intakes = ref.watch(_intakesProvider(widget.date));
    final settings = ref.watch(settingsProvider).value;
    final day = DateTime.parse(widget.date);
    final today = isoDate(ref.read(clockProvider)());
    if (!loaded &&
        morning.hasValue &&
        evening.hasValue &&
        intakes.hasValue &&
        settings != null) {
      _load(morning.value, evening.value, intakes.value!);
    }
    if (!loaded) {
      return Scaffold(appBar: AppBar(title: Text(shortDate(day))));
    }
    // Supplements: the rows saved that evening, else today's schedule.
    final supps = hadEvening
        ? [for (final x in intakes.value!) (id: x.supplementId, name: x.name)]
        : [
            for (final s in settings!.supplements)
              if (s.scheduledOn(day)) (id: s.id, name: s.name),
          ];
    Widget section(String title, String? note) => Padding(
      padding: const EdgeInsets.only(top: kGapL, bottom: kGapS),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleMedium),
          if (note != null)
            Text(
              note,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
        ],
      ),
    );
    Widget gap(Widget w) => Padding(
      padding: const EdgeInsets.only(bottom: kGapM),
      child: w,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${_weekday[day.weekday - 1]} ${shortDate(day)}'
          '${widget.date == today ? ' · today' : ''}',
        ),
      ),
      body: SingleChildScrollView(
        padding: screenPadding(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (widget.date != today)
              Text(
                'Changes keep the original answers in the audit log.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            section(
              'Morning check-in',
              hadMorning ? null : 'Not done that day',
            ),
            gap(
              ChoiceRow<int>(
                label: 'Energy',
                keyPrefix: 'energy',
                options: _lowGoodHigh,
                selected: energy,
                onSelected: (v) => setState(() => energy = v),
              ),
            ),
            gap(
              ChoiceRow<int>(
                label: 'Mood',
                keyPrefix: 'mood',
                options: _lowGoodHigh,
                selected: mood,
                onSelected: (v) => setState(() => mood = v),
              ),
            ),
            gap(
              ChoiceRow<int>(
                label: 'Stress',
                keyPrefix: 'stress',
                options: const {1: 'low', 2: 'medium', 3: 'high'},
                selected: stress,
                onSelected: (v) => setState(() => stress = v),
              ),
            ),
            gap(
              ChoiceRow<int>(
                label: 'Sleep',
                keyPrefix: 'sleep',
                options: const {1: '1', 2: '2', 3: '3', 4: '4', 5: '5'},
                selected: sleep,
                onSelected: (v) => setState(() => sleep = v),
              ),
            ),
            gap(
              ChoiceRow<int>(
                label: 'Soreness',
                keyPrefix: 'soreness',
                options: const {
                  0: 'none',
                  1: 'mild',
                  2: 'moderate',
                  3: 'severe',
                },
                selected: soreness ?? 0,
                allowClear: false,
                onSelected: (v) => setState(() => soreness = v),
              ),
            ),
            gap(
              ChoiceRow<String>(
                label: 'Illness',
                keyPrefix: 'illness',
                options: const {'none': 'none', 'mild': 'mild', 'sick': 'sick'},
                selected: illness ?? 'none',
                allowClear: false,
                onSelected: (v) => setState(() => illness = v),
              ),
            ),
            gap(
              ChoiceRow<int>(
                label: 'Alcohol the day before',
                keyPrefix: 'alcohol',
                options: const {0: '0', 1: '1', 2: '2', 3: '3', 4: '4+'},
                selected: alcohol ?? 0,
                allowClear: false,
                onSelected: (v) => setState(() => alcohol = v),
              ),
            ),
            section(
              'Evening check-in',
              hadEvening ? null : 'Not done that day',
            ),
            gap(
              ChoiceRow<String>(
                label: 'Protein target hit?',
                keyPrefix: 'protein',
                options: const {'yes': 'Yes', 'partly': 'Partly', 'no': 'No'},
                selected: protein,
                onSelected: (v) => setState(() => protein = v),
              ),
            ),
            if (supps.isNotEmpty) ...[
              Text('Supplements taken', style: theme.textTheme.labelLarge),
              const SizedBox(height: 4),
              Wrap(
                spacing: kGapS,
                runSpacing: kGapS,
                children: [
                  for (final s in supps)
                    FilterChip(
                      key: ValueKey('supp-${s.id}'),
                      label: Text(s.name),
                      selected: !notTaken.contains(s.id),
                      onSelected: (on) => setState(
                        () => on ? notTaken.remove(s.id) : notTaken.add(s.id),
                      ),
                    ),
                ],
              ),
            ],
            const SizedBox(height: kGapL),
            FilledButton(
              key: const ValueKey('daySave'),
              onPressed: _save,
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _save() async {
    final repo = ref.read(dailyRepositoryProvider);
    final settings = await ref.read(settingsProvider.future);
    final morningAnswered = [energy, mood, stress, sleep].any((x) => x != null);
    // A forgotten check-in is added only when something was answered.
    if (hadMorning || morningAnswered) {
      await repo.editMorning(
        widget.date,
        MorningAnswers(
          energy: energy,
          mood: mood,
          stress: stress,
          sleepQuality: sleep,
          soreness: soreness ?? 0,
          illness: illness ?? 'none',
          alcohol: alcohol ?? 0,
        ),
      );
    }
    if (hadEvening || protein != null) {
      final r = await ref.read(replayProvider.future);
      await repo.editEvening(
        date: widget.date,
        protein: protein,
        notTaken: notTaken,
        settings: settings,
        proteinTarget: proteinTargetG(
          settings.proteinFactor,
          r.engine.bodyweightAverage(localDay(DateTime.parse(widget.date))),
        ),
      );
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Saved')));
    Navigator.pop(context);
  }
}

const _weekday = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
