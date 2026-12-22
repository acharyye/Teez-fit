import 'package:drift/drift.dart' show OrderingTerm;
import 'package:engine/engine.dart' show Day;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/database.dart';
import '../../data/engine_bridge.dart';
import '../../health/source.dart';
import '../../shared/format.dart';
import '../../shared/dots.dart';
import '../../shared/theme.dart';
import '../../shared/trend_chart.dart';
import '../../shared/widgets.dart';
import 'series.dart';

final allWeightsProvider = StreamProvider<List<BodyWeight>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.select(db.bodyWeights).watch();
});

final compositionRecordsProvider = StreamProvider<List<HealthRecord>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.healthRecords)..where(
        (r) => r.type.isIn(const [HealthType.bodyFat, HealthType.leanMass]),
      ))
      .watch();
});

final renphoRowsProvider = StreamProvider<List<RenphoMeasurement>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(
    db.renphoMeasurements,
  )..orderBy([(m) => OrderingTerm.asc(m.measuredAt)])).watch();
});

/// The range control shared by every Body chart.
class RangeChips extends StatelessWidget {
  const RangeChips({super.key, required this.range, required this.onChanged});

  final ChartRange range;
  final ValueChanged<ChartRange> onChanged;

  @override
  Widget build(BuildContext context) => ChoiceRow<ChartRange>(
    keyPrefix: 'range',
    allowClear: false,
    options: const {
      ChartRange.weeks4: '4 weeks',
      ChartRange.months3: '3 months',
      ChartRange.all: 'All',
    },
    selected: range,
    onSelected: (r) => onChanged(r ?? range),
  );
}

/// x range for [range]: from its start (or the first data day) to today.
(Day, Day) _window(ChartRange range, Day today, Iterable<Day> days) {
  final first = days.isEmpty ? today : days.reduce((a, b) => a < b ? a : b);
  return (rangeStart(range, today) ?? first, today);
}

class _Heading extends StatelessWidget {
  const _Heading(this.text, {this.note});
  final String text;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: kGapS),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TileLabel(text),
          if (note != null)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                note!,
                style: theme.textTheme.bodySmall?.copyWith(color: kGrey),
              ),
            ),
        ],
      ),
    );
  }
}

/// Bodyweight: daily dots and the 7-day mean (spec 04 §4.4).
class WeightChart extends ConsumerWidget {
  const WeightChart({super.key, required this.range});
  final ChartRange range;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rows = ref.watch(allWeightsProvider).value ?? const <BodyWeight>[];
    final today = localDay(ref.read(clockProvider)());
    final daily = weightByDay(rows);
    final (from, to) = _window(range, today, daily.keys);
    return Column(
      key: const ValueKey('weightChart'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Heading('Weight', note: 'Dots: daily · line: 7-day average'),
        TrendChart(
          dots: daily,
          line: rollingMean(daily),
          from: from,
          to: to,
          format: (v) => '${v.toStringAsFixed(1)} kg',
        ),
      ],
    );
  }
}

/// Body fat % and lean mass with their 7-day means, plus the Renpho CSV
/// extras of the latest import (spec 04 §4.4).
class CompositionCharts extends ConsumerWidget {
  const CompositionCharts({super.key, required this.range});
  final ChartRange range;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weights = weightByDay(
      ref.watch(allWeightsProvider).value ?? const <BodyWeight>[],
    );
    final csv =
        ref.watch(renphoRowsProvider).value ?? const <RenphoMeasurement>[];
    final c = composition(
      health:
          ref.watch(compositionRecordsProvider).value ?? const <HealthRecord>[],
      csv: csv,
      weights: weights,
    );
    final today = localDay(ref.read(clockProvider)());
    final (from, to) = _window(range, today, [...c.fat.keys, ...c.lean.keys]);
    final derivedShown = c.leanDerived.any((d) => d >= from && d <= to);
    return Column(
      key: const ValueKey('compositionCharts'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Heading('Body fat'),
        TrendChart(
          dots: c.fat,
          line: rollingMean(c.fat),
          from: from,
          to: to,
          format: (v) => '${v.toStringAsFixed(1)} %',
        ),
        const SizedBox(height: kGapL),
        _Heading(
          'Lean mass',
          note: derivedShown
              ? 'Derived as weight × (1 − body fat) where the scale gives '
                    'no lean mass'
              : null,
        ),
        TrendChart(
          dots: c.lean,
          line: rollingMean(c.lean),
          from: from,
          to: to,
          format: (v) => '${v.toStringAsFixed(1)} kg',
        ),
        if (csv.isNotEmpty) ...[
          const SizedBox(height: kGapL),
          RenphoExtras(row: csv.last),
        ],
      ],
    );
  }
}

/// The Renpho CSV values Health Connect doesn't carry (spec 02 §4.4), from
/// the latest imported measurement.
class RenphoExtras extends StatelessWidget {
  const RenphoExtras({super.key, required this.row});
  final RenphoMeasurement row;

  @override
  Widget build(BuildContext context) {
    String n(double? v, String unit, [int digits = 1]) =>
        v == null ? '–' : '${v.toStringAsFixed(digits)}$unit';
    final lines = [
      ('Muscle mass', n(row.muscleMassKg, ' kg')),
      ('Skeletal muscle', n(row.skeletalMusclePct, ' %')),
      ('Body water', n(row.bodyWaterPct, ' %')),
      ('Bone mass', n(row.boneMassKg, ' kg')),
      ('Visceral fat', n(row.visceralFat, '', 0)),
      ('Subcutaneous fat', n(row.subcutaneousFatPct, ' %')),
      ('Protein', n(row.proteinPct, ' %')),
      ('BMR', n(row.bmrKcal, ' kcal', 0)),
      ('Metabolic age', n(row.metabolicAge, '', 0)),
    ].where((l) => l.$2 != '–');
    if (lines.isEmpty) return const SizedBox.shrink();
    return Column(
      key: const ValueKey('renphoExtras'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Heading(
          'Renpho extras',
          note: 'From the CSV import · ${shortDate(row.measuredAt.toLocal())}',
        ),
        for (final (label, value) in lines)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Row(
              children: [
                Expanded(child: Text(label)),
                Text(value),
              ],
            ),
          ),
      ],
    );
  }
}

/// e1RM per primary lift: session E as dots, the trend Ê as the line
/// (spec 04 §4.4, 01 §5).
class StrengthChart extends ConsumerStatefulWidget {
  const StrengthChart({super.key, required this.range});
  final ChartRange range;

  @override
  ConsumerState<StrengthChart> createState() => _StrengthChartState();
}

class _StrengthChartState extends ConsumerState<StrengthChart> {
  String? selected;

  @override
  Widget build(BuildContext context) {
    final exercises = ref.watch(exercisesProvider).value ?? const <Exercise>[];
    final lifts = [
      for (final e in exercises)
        if (e.isPrimary && e.inProgram) e,
    ];
    final r = ref.watch(replayProvider).value;
    if (lifts.isEmpty || r == null) return const SizedBox.shrink();
    final id = selected ?? lifts.first.id;
    final series = e1rmSeries([
      for (final s in r.results.values)
        if (!s.isDeload) s.exercises,
    ], id);
    final today = localDay(ref.read(clockProvider)());
    final (from, to) = _window(widget.range, today, series.map((s) => s.day));
    return Column(
      key: const ValueKey('strengthChart'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Heading(
          'Strength (e1RM)',
          note: 'Dots: each session · line: trend Ê',
        ),
        DropdownButtonFormField<String>(
          key: const ValueKey('liftPicker'),
          initialValue: id,
          isExpanded: true,
          items: [
            for (final l in lifts)
              DropdownMenuItem(value: l.id, child: Text(l.name)),
          ],
          onChanged: (v) => setState(() => selected = v),
        ),
        const SizedBox(height: kGapM),
        TrendChart(
          dots: {for (final s in series) s.day: s.e},
          line: [for (final s in series) (day: s.day, v: s.eHat)],
          from: from,
          to: to,
          format: (v) => '${kg(double.parse(v.toStringAsFixed(1)))} kg',
          empty: 'No sessions of this lift in this range yet',
        ),
      ],
    );
  }
}
