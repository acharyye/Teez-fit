import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/daily_repository.dart';
import '../../data/database.dart';
import '../../data/weights.dart';
import '../../health/summary.dart';
import '../../shared/theme.dart';
import '../../shared/widgets.dart';

const _lowGoodHigh = {1: 'low', 2: 'good', 3: 'high'};

/// Today's weight (scale first, then manual), shown read-only as a sanity
/// check (spec 04 §4.2).
final _todayWeightProvider = StreamProvider.family<BodyWeight?, String>((
  ref,
  date,
) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.bodyWeights)..where((b) => b.date.equals(date)))
      .watch()
      .map((rows) => dailyWeights(rows)[date]);
});

/// Morning check-in (spec 04 §4.2): seven chip rows on one screen and Done.
/// Energy, mood, stress and sleep have no default; soreness, illness and
/// alcohol default to none / none / 0, applied only when Done is tapped.
class MorningCard extends ConsumerStatefulWidget {
  const MorningCard({super.key, required this.date});
  final String date;

  @override
  ConsumerState<MorningCard> createState() => _MorningCardState();
}

class _MorningCardState extends ConsumerState<MorningCard> {
  int? energy, mood, stress, sleep, soreness, alcohol;
  String? illness;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final weight = ref.watch(_todayWeightProvider(widget.date)).value;
    final health = ref.watch(healthRecordsSinceProvider(widget.date)).value;
    final night = health == null ? null : sleepEndingOn(widget.date, health);
    // Labels never wrap mid-word: one line, scaled down if the font is wide.
    Widget row(String label, Widget chips, {String? sub}) => Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          SizedBox(
            width: 78,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    label.toUpperCase(),
                    maxLines: 1,
                    style: kLabelStyle,
                  ),
                ),
                if (sub != null)
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      sub,
                      maxLines: 1,
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
              ],
            ),
          ),
          Expanded(child: chips),
        ],
      ),
    );
    return Card(
      key: const ValueKey('morningCard'),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('Morning check-in', style: theme.textTheme.titleMedium),
                const SizedBox(width: 8),
                if (weight != null)
                  Expanded(
                    child: Text(
                      '${weight.kg.toStringAsFixed(1)} kg today'
                      '${weight.source == 'manual' ? '' : ' (scale)'}',
                      key: const ValueKey('morningWeight'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.right,
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            row(
              'Energy',
              ChoiceRow<int>(
                keyPrefix: 'energy',
                options: _lowGoodHigh,
                selected: energy,
                onSelected: (v) => setState(() => energy = v),
              ),
            ),
            row(
              'Mood',
              ChoiceRow<int>(
                keyPrefix: 'mood',
                options: _lowGoodHigh,
                selected: mood,
                onSelected: (v) => setState(() => mood = v),
              ),
            ),
            row(
              'Stress',
              ChoiceRow<int>(
                keyPrefix: 'stress',
                options: const {1: 'low', 2: 'medium', 3: 'high'},
                selected: stress,
                onSelected: (v) => setState(() => stress = v),
              ),
            ),
            row(
              'Sleep',
              // Fitbit's sleep time, read-only, beside your own rating.
              sub: night == null ? null : hoursMinutes(night.asleepMin),
              ChoiceRow<int>(
                keyPrefix: 'sleep',
                options: const {1: '1', 2: '2', 3: '3', 4: '4', 5: '5'},
                selected: sleep,
                onSelected: (v) => setState(() => sleep = v),
              ),
            ),
            row(
              'Soreness',
              ChoiceRow<int>(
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
            row(
              'Illness',
              ChoiceRow<String>(
                keyPrefix: 'illness',
                options: const {'none': 'none', 'mild': 'mild', 'sick': 'sick'},
                selected: illness ?? 'none',
                allowClear: false,
                onSelected: (v) => setState(() => illness = v),
              ),
            ),
            row(
              'Alcohol',
              sub: 'yesterday',
              ChoiceRow<int>(
                keyPrefix: 'alcohol',
                options: const {0: '0', 1: '1', 2: '2', 3: '3', 4: '4+'},
                selected: alcohol ?? 0,
                allowClear: false,
                onSelected: (v) => setState(() => alcohol = v),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Sleep: 1 very poor … 5 excellent',
                    style: theme.textTheme.bodySmall,
                  ),
                ),
                FilledButton(
                  key: const ValueKey('morningDone'),
                  onPressed: _done,
                  child: const Text('Done'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _done() async {
    final repo = ref.read(dailyRepositoryProvider);
    final messenger = ScaffoldMessenger.of(context);
    await repo.saveMorning(
      MorningAnswers(
        energy: energy,
        mood: mood,
        stress: stress,
        sleepQuality: sleep,
        soreness: soreness,
        illness: illness,
        alcohol: alcohol,
      ),
    );
    final date = widget.date;
    messenger.showSnackBar(
      SnackBar(
        content: const Text('Morning check-in saved'),
        persist: false, // an Undo bar must not stay over buttons
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => repo.deleteMorning(date),
        ),
      ),
    );
  }
}
