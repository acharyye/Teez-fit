import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/database.dart';
import '../../data/engine_bridge.dart';
import '../../data/settings.dart' show isoDate;
import '../../health/source.dart';
import '../../health/summary.dart';
import '../../shared/dots.dart';
import '../../shared/theme.dart';
import '../../shared/widgets.dart';
import 'body_charts.dart';
import '../settings/settings_screen.dart';
import 'measurements.dart';
import 'photos.dart';
import 'series.dart';

final recentWeightsProvider = StreamProvider<List<BodyWeight>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.bodyWeights)
        ..orderBy([(b) => OrderingTerm.desc(b.measuredAt)])
        ..limit(14))
      .watch();
});

/// Body tab (spec 04 §4.4): the bodyweight quick entry (spec 01 §11.2), the
/// charts (weight, composition, e1RM), tape measurements, progress photos,
/// protein, and the latest Health Connect values.
class BodyScreen extends ConsumerStatefulWidget {
  const BodyScreen({super.key});

  @override
  ConsumerState<BodyScreen> createState() => _BodyScreenState();
}

class _BodyScreenState extends ConsumerState<BodyScreen> {
  double? value;
  ChartRange range = ChartRange.weeks4;

  @override
  Widget build(BuildContext context) {
    final weights =
        ref.watch(recentWeightsProvider).value ?? const <BodyWeight>[];
    final r = ref.watch(replayProvider).value;
    final now = ref.read(clockProvider)();
    final avg = r?.engine.bodyweightAverage(localDay(now));
    final v = value ?? (weights.isEmpty ? 70.0 : weights.first.kg);
    final theme = Theme.of(context);
    Widget tile(Widget child) => Padding(
      padding: const EdgeInsets.only(bottom: kGapS),
      child: Tile(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
        child: child,
      ),
    );
    return Scaffold(
      appBar: settingsAppBar(context, 'Body'),
      // Not lazy: off-screen sections keep their state (chosen lift).
      // Each section is a tile (decision #46).
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          16,
          4,
          16,
          16 + MediaQuery.paddingOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            tile(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const TileLabel('7-day average · kg'),
                  const SizedBox(height: kGapS),
                  avg == null
                      ? Text(
                          'No 7-day average yet',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: kGrey,
                          ),
                        )
                      : Text(
                          avg.toStringAsFixed(1),
                          key: const ValueKey('bwAverage'),
                          style: numberStyle(44),
                        ),
                  const SizedBox(height: kGapL - kGapS),
                  const TileLabel('Morning weight'),
                  const SizedBox(height: kGapS),
                  // Wraps the Save button below the stepper on narrow
                  // screens.
                  Wrap(
                    spacing: 16,
                    runSpacing: kGapM,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      NumberStepper(
                        keyPrefix: 'bw',
                        value: v,
                        step: 0.1,
                        min: 30,
                        max: 250,
                        format: (x) => '${x.toStringAsFixed(1)} kg',
                        onChanged: (x) => setState(
                          () => value = double.parse(x.toStringAsFixed(1)),
                        ),
                      ),
                      FilledButton(
                        key: const ValueKey('bwSave'),
                        onPressed: () => _save(v, avg),
                        child: const Text('SAVE'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: kGapS),
            RangeChips(
              range: range,
              onChanged: (r) => setState(() => range = r),
            ),
            const SizedBox(height: kGapM),
            tile(WeightChart(range: range)),
            tile(CompositionCharts(range: range)),
            tile(StrengthChart(range: range)),
            tile(const MeasurementsSection()),
            tile(const PhotosSection()),
            tile(const ProteinSummary()),
            tile(const HealthSummary()),
            tile(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const TileLabel('Recent weights'),
                  const SizedBox(height: kGapS),
                  for (final w in weights)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 84,
                            child: Text(
                              '${w.kg.toStringAsFixed(1)} kg',
                              style: theme.textTheme.bodyLarge,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              '${w.date} '
                              '${w.measuredAt.hour.toString().padLeft(2, '0')}:'
                              '${w.measuredAt.minute.toString().padLeft(2, '0')}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: kGrey,
                              ),
                            ),
                          ),
                          TileLabel(switch (w.source) {
                            'health_connect' => 'scale',
                            'renpho_csv' => 'Renpho CSV',
                            _ => 'manual',
                          }),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _save(double kgValue, double? avg) async {
    // Typo guard (spec 01 §11.1): more than 2 kg from the 7-day average.
    if (avg != null && (kgValue - avg).abs() > 2) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Typo?'),
          content: Text(
            '${kgValue.toStringAsFixed(1)} kg is more than 2 kg away from your '
            '7-day average (${avg.toStringAsFixed(1)} kg).',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Fix it'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('It is right'),
            ),
          ],
        ),
      );
      if (ok != true) return;
    }
    final settings = await ref.read(settingsProvider.future);
    await ref.read(repositoryProvider).addBodyweight(kgValue, settings);
    if (mounted) {
      setState(() => value = null);
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Weight saved')));
    }
  }
}

final eveningSinceProvider =
    StreamProvider.family<List<EveningCheckin>, String>((ref, date) {
      final db = ref.watch(databaseProvider);
      return (db.select(
        db.eveningCheckins,
      )..where((e) => e.date.isBiggerOrEqualValue(date))).watch();
    });

/// Today's protein target and the last 7 days' answers (spec 04 §4.4,
/// 02 §7 adherence).
class ProteinSummary extends ConsumerWidget {
  const ProteinSummary({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final target = ref.watch(proteinTargetProvider);
    final now = ref.read(clockProvider)();
    final since = isoDate(DateTime(now.year, now.month, now.day - 6));
    final rows =
        ref.watch(eveningSinceProvider(since)).value ??
        const <EveningCheckin>[];
    int count(String a) => rows.where((r) => r.proteinTargetHit == a).length;
    return Column(
      key: const ValueKey('proteinSummary'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const TileLabel('Protein'),
        const SizedBox(height: kGapS),
        Text(
          target == null
              ? 'Target appears once there is a 7-day weight average'
              : 'Target today: ≈ $target g',
          key: const ValueKey('proteinTarget'),
        ),
        const SizedBox(height: 4),
        Text(
          'Last 7 days: ${count('yes')} yes · ${count('partly')} partly · '
          '${count('no')} no',
          key: const ValueKey('proteinWeek'),
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

/// The latest values from Health Connect over the last week (spec 02
/// §4.4–4.5), read-only.
class HealthSummary extends ConsumerWidget {
  const HealthSummary({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final now = ref.read(clockProvider)();
    final today = isoDate(now);
    final dates = [
      for (var i = 0; i < 7; i++)
        isoDate(DateTime(now.year, now.month, now.day - i)),
    ];
    final rows = ref.watch(healthRecordsSinceProvider(dates.last)).value;
    String day(String d) => d == today
        ? 'today'
        : d == dates[1]
        ? 'yesterday'
        : d.substring(5);

    (String, HealthRecord)? latest(String type) {
      for (final d in dates) {
        final r = latestOn(type, d, rows!);
        if (r != null) return (d, r);
      }
      return null;
    }

    String fmt(String type, String Function(double) f) =>
        switch (latest(type)) {
          (final d, final r) => '${f(r.value)} (${day(d)})',
          null => '–',
        };

    final lines = <(String, String)>[];
    if (rows != null && rows.isNotEmpty) {
      final night = [for (final d in dates.take(2)) (d, sleepEndingOn(d, rows))]
          .where((x) => x.$2 != null)
          .firstOrNull;
      lines.addAll([
        (
          'Sleep',
          night == null ? '–' : '${_sleepText(night.$2!)} (${day(night.$1)})',
        ),
        ('HRV', fmt(HealthType.hrv, (v) => '${v.toStringAsFixed(0)} ms')),
        (
          'Resting HR',
          fmt(HealthType.restingHr, (v) => '${v.toStringAsFixed(0)} bpm'),
        ),
        (
          'Steps',
          [
            for (final d in dates.take(2))
              if (stepsOn(d, rows) case final n?) '$n (${day(d)})',
          ].join(' · ').ifEmpty('–'),
        ),
        (
          'Body fat',
          fmt(HealthType.bodyFat, (v) => '${v.toStringAsFixed(1)} %'),
        ),
        (
          'Lean mass',
          fmt(HealthType.leanMass, (v) => '${v.toStringAsFixed(1)} kg'),
        ),
      ]);
    }
    return Column(
      key: const ValueKey('healthSummary'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const TileLabel('From Health Connect'),
        const SizedBox(height: kGapS),
        if (lines.isEmpty)
          Text(
            'Nothing yet. Connect Health Connect in Settings; Renpho and '
            'Fitbit data then appear here automatically.',
            style: theme.textTheme.bodySmall,
          ),
        for (final (label, value) in lines)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 112, child: Text(label)),
                Expanded(child: Text(value, key: ValueKey('hs-$label'))),
              ],
            ),
          ),
      ],
    );
  }
}

String _sleepText(SleepNight n) {
  final deep = n.stages[HealthType.sleepDeep];
  final rem = n.stages[HealthType.sleepRem];
  return [
    '${hoursMinutes(n.asleepMin)} asleep',
    if (deep != null) 'deep ${hoursMinutes(deep)}',
    if (rem != null) 'REM ${hoursMinutes(rem)}',
  ].join(', ');
}

extension on String {
  String ifEmpty(String other) => isEmpty ? other : this;
}
