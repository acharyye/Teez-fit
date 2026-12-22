import 'package:engine/engine.dart' show dateOf, weekStartOf;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/engine_bridge.dart';
import '../../data/settings.dart' show isoDate;
import '../../data/weights.dart';
import '../../health/source.dart';
import '../../health/summary.dart';
import '../../shared/dots.dart';
import '../../shared/format.dart';
import '../../shared/theme.dart';
import '../body/body_charts.dart' show allWeightsProvider;
import '../body/body_screen.dart' show eveningSinceProvider;
import '../insights/insights_screen.dart' show weekInsightsProvider;
import '../insights/weekly.dart' as weekly;
import '../train/plan.dart';
import 'missed_card.dart' show missedReasons;
import '../train/train_screen.dart';

/// Height of a square tile in the Today grid.
const double kSquareTile = 172;

/// The last [n] local dates up to [now], oldest first.
List<String> lastDates(DateTime now, int n) => [
  for (var i = n - 1; i >= 0; i--)
    isoDate(DateTime(now.year, now.month, now.day - i)),
];

/// Two tiles side by side.
class TilePair extends StatelessWidget {
  const TilePair(this.left, this.right, {super.key});
  final Widget left;
  final Widget right;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(child: left),
      const SizedBox(width: kGapS),
      Expanded(child: right),
    ],
  );
}

/// The workout due: name in dot letters, one dot per exercise, Start.
class WorkoutTile extends ConsumerWidget {
  const WorkoutTile({super.key, required this.onTrain});
  final VoidCallback onTrain;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider).value;
    final r = ref.watch(replayProvider).value;
    final all = ref.watch(exercisesProvider).value;
    final active = ref.watch(activeSessionProvider).value;
    final last = ref.watch(lastFinishedProvider).value;
    final now = ref.read(clockProvider)();
    if (settings == null || r == null || all == null) {
      return const SizedBox.shrink();
    }
    final day = suggestedDay(settings, now, last);
    final scheduled = settings.trainsOn(now);
    final next = scheduled ? null : settings.nextTrainingDate(now);
    final exs = dayExercises(all, day.name);
    final deload = r.engine.isDeloadWeek(localDay(now));
    final label = scheduled
        ? 'Due today'
        : next == null
        ? 'Rest day · next'
        : 'Rest day · next ${dueWhen(now, next)}';
    return Tile(
      key: const ValueKey('workoutCard'),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: TileLabel(label)),
              TileLabel('${exs.length} exercises'),
            ],
          ),
          const SizedBox(height: 14),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(dayNames[day]!.toUpperCase(), style: numberStyle(48)),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              DotRow([for (final _ in exs) Dot.off]),
              if (deload) ...[
                const SizedBox(width: kGapM),
                const TileLabel('Deload week', color: kWhite),
              ] else if (exs.isNotEmpty) ...[
                const SizedBox(width: kGapM),
                Expanded(
                  child: Text(
                    '${exs.first.name} first',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: kGrey),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              key: const ValueKey('workoutStart'),
              onPressed: onTrain,
              child: Text(
                active == null
                    ? 'START ${dayNames[day]!.toUpperCase()}'
                    : 'CONTINUE WORKOUT',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A square tile: label, big number, footer.
class _NumberTile extends StatelessWidget {
  const _NumberTile({
    super.key,
    required this.label,
    required this.value,
    required this.footer,
    this.dim = false,
  });

  final String label;
  final String value;
  final Widget footer;
  final bool dim;

  @override
  Widget build(BuildContext context) => Tile(
    height: kSquareTile,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TileLabel(label),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          // No value: a row of empty dots (a dot-digit "--" read as noise).
          child: dim
              ? const SizedBox(
                  height: 40,
                  child: Center(
                    child: DotRow([
                      Dot.off,
                      Dot.off,
                      Dot.off,
                      Dot.off,
                    ], size: 9),
                  ),
                )
              : Text(value, style: numberStyle(40)),
        ),
        footer,
      ],
    ),
  );
}

/// Today's (or the latest) weight and the last 7 days as dots.
class WeightTile extends ConsumerWidget {
  const WeightTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.read(clockProvider)();
    final rows = ref.watch(allWeightsProvider).value ?? const [];
    final records =
        ref.watch(healthRecordsSinceProvider(lastDates(now, 7).first)).value ??
        const [];
    final daily = dailyWeights(rows);
    final dates = lastDates(now, 7);
    final week = [for (final d in dates) daily[d]?.kg];
    final latestDate = (daily.keys.toList()..sort()).lastOrNull;
    final latest = latestDate == null ? null : daily[latestDate]!.kg;
    final fat = [
      for (final r in records)
        if (r.type == HealthType.bodyFat) r,
    ]..sort((a, b) => a.startAt.compareTo(b.startAt));
    return _NumberTile(
      key: const ValueKey('weightTile'),
      label: 'Weight · kg',
      value: latest == null ? '--' : latest.toStringAsFixed(2),
      dim: latest == null,
      footer: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          DotColumns(week),
          const SizedBox(width: kGapS),
          if (fat.isNotEmpty)
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.bottomRight,
                child: Text(
                  '${fat.last.value.toStringAsFixed(1)} % fat',
                  style: Theme.of(context).textTheme.labelSmall
                      ?.copyWith(color: kGrey),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// The protein target and the last 7 evening answers as dots.
class ProteinTile extends ConsumerWidget {
  const ProteinTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.read(clockProvider)();
    final dates = lastDates(now, 7);
    final target = ref.watch(proteinTargetProvider);
    final answers = {
      for (final e
          in ref.watch(eveningSinceProvider(dates.first)).value ?? const [])
        e.date: e.proteinTargetHit,
    };
    final dots = [
      for (final d in dates)
        switch (answers[d]) {
          'yes' => Dot.on,
          'partly' => Dot.part,
          'no' => Dot.off,
          _ => d == dates.last ? Dot.open : Dot.off,
        },
    ];
    final answered = answers.values.length;
    final hit = answers.values.where((a) => a == 'yes').length;
    return _NumberTile(
      key: const ValueKey('proteinTile'),
      label: 'Protein · g',
      value: target == null ? '--' : '$target',
      dim: target == null,
      footer: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DotRow(dots, size: 9, gap: 5),
          const SizedBox(height: 6),
          Text(
            target == null
                ? 'Needs a weight'
                : answered == 0
                ? 'No answers yet'
                : 'Hit $hit of $answered days',
            maxLines: 1,
            style: Theme.of(context).textTheme.labelSmall
                ?.copyWith(color: kGrey),
          ),
        ],
      ),
    );
  }
}

/// This week's training days as dots: done white, missed red, today a ring.
class WeekTile extends ConsumerWidget {
  const WeekTile({super.key});

  static const _letters = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.read(clockProvider)();
    final today = localDay(now);
    final w = ref.watch(weekInsightsProvider(weekStartOf(today))).value;
    if (w == null) return const SizedBox.shrink();
    Dot dot(weekly.WeekDay d) => switch (d.status) {
      weekly.DayStatus.done => Dot.on,
      weekly.DayStatus.missed || weekly.DayStatus.notLogged => Dot.alert,
      weekly.DayStatus.upcoming => d.day == today ? Dot.open : Dot.planned,
      weekly.DayStatus.rest => d.planned == null ? Dot.off : Dot.planned,
    };
    final done = w.days.where((d) => d.status == weekly.DayStatus.done).length;
    final planned = w.days.where((d) => d.planned != null).length;
    final missed = [
      for (final d in w.days)
        if (d.status == weekly.DayStatus.missed && d.planned != null)
          '${weekdayShort(dateOf(d.day))} missed'
              '${d.missedReason == null ? '' : ' · ${(missedReasons[d.missedReason] ?? d.missedReason!).toLowerCase()}'}',
    ];
    final theme = Theme.of(context);
    return Tile(
      key: const ValueKey('weekTile'),
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(child: TileLabel('This week')),
              TileLabel('$done / $planned done'),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              for (final d in w.days)
                Expanded(
                  child: Column(
                    children: [
                      DotMark(dot(d), size: 14),
                      const SizedBox(height: 8),
                      Text(
                        _letters[dateOf(d.day).weekday - 1],
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: d.day == today ? kWhite : kGrey,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          if (missed.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              '${missed.join(' · ')}. A missed workout moves to the next '
              'training day.',
              style: theme.textTheme.bodySmall?.copyWith(color: kGrey),
            ),
          ],
        ],
      ),
    );
  }
}

/// Steps today (Fitbit first, else the phone) and the last 7 days.
class StepsTile extends ConsumerWidget {
  const StepsTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.read(clockProvider)();
    final dates = lastDates(now, 7);
    final rows =
        ref.watch(healthRecordsSinceProvider(dates.first)).value ?? const [];
    final steps = [for (final d in dates) stepsOn(d, rows)];
    final today = steps.last;
    final wearable = rows.any(
      (r) => r.type == HealthType.steps && isWearableOrigin(r.origin),
    );
    return _NumberTile(
      key: const ValueKey('stepsTile'),
      label: 'Steps',
      value: today == null ? '--' : '$today',
      dim: today == null,
      footer: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // One dot per 1000 steps, up to 10 000.
          DotColumns(
            [for (final s in steps) s?.toDouble()],
            rows: 10,
            bars: true,
            max: 10000,
            size: 4,
            gap: 2,
          ),
          const SizedBox(width: kGapS),
          if (steps.any((s) => s != null))
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.bottomRight,
                child: Text(
                  wearable ? 'fitbit' : 'phone',
                  style: Theme.of(context).textTheme.labelSmall
                      ?.copyWith(color: kGrey),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Last night's sleep (wearable).
class SleepTile extends ConsumerWidget {
  const SleepTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.read(clockProvider)();
    final date = isoDate(now);
    final yesterday = isoDate(DateTime(now.year, now.month, now.day - 1));
    final rows =
        ref.watch(healthRecordsSinceProvider(yesterday)).value ?? const [];
    final night = sleepEndingOn(date, rows);
    final min = night?.asleepMin;
    return _NumberTile(
      key: const ValueKey('sleepTile'),
      label: 'Sleep · h',
      value: min == null
          ? '--'
          : '${min ~/ 60}:${(min % 60).toString().padLeft(2, '0')}',
      dim: min == null,
      footer: Text(
        min == null ? 'No sleep data yet' : hoursMinutes(min),
        maxLines: 2,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: kGrey),
      ),
    );
  }
}

/// "Mon" for a date.
String weekdayShort(DateTime d) =>
    const ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'][d.weekday - 1];
