import 'package:drift/drift.dart' hide Column;
import 'package:engine/engine.dart' show Day, dateOf, weekStartOf;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/engine_bridge.dart';
import '../../data/periodic.dart' show experimentWeek;
import '../../data/settings.dart';
import '../../health/source.dart';
import '../../health/summary.dart' show hoursMinutes;
import '../../shared/dots.dart';
import '../../shared/format.dart';
import '../../shared/theme.dart';
import '../settings/settings_screen.dart';
import '../today/missed_card.dart' show missedReasons;
import '../train/plan.dart' show dayNames;
import 'day_screen.dart';
import 'weekly.dart';

/// Ticks whenever data shown in Insights changes.
final _insightInputsProvider = StreamProvider<int>((ref) {
  final db = ref.watch(databaseProvider);
  var tick = 0;
  return db
      .tableUpdates(
        TableUpdateQuery.onAllTables([
          db.sessions,
          db.setLogs,
          db.missedSessions,
          db.morningCheckins,
          db.eveningCheckins,
          db.supplementIntakes,
          db.healthRecords,
        ]),
      )
      .map((_) => ++tick);
});

const _recoveryTypes = [
  HealthType.hrv,
  HealthType.restingHr,
  HealthType.sleepSession,
  ...HealthType.sleepStages,
];

/// The weekly view of the week starting on [monday] (an engine day).
final weekInsightsProvider = FutureProvider.family<WeekInsights, Day>((
  ref,
  monday,
) async {
  ref.watch(_insightInputsProvider);
  final db = ref.watch(databaseProvider);
  final settings = await ref.watch(settingsProvider.future);
  final r = await ref.watch(replayProvider.future);
  final firstUse = await ref.watch(firstUseProvider.future);
  final today = localDay(ref.read(clockProvider)());
  final from = isoDate(dateOf(monday));
  final to = isoDate(dateOf(monday + 6));

  final sessions = await db.select(db.sessions).get();
  final ids = [
    for (final s in sessions)
      if (localDay(s.startedAt) >= monday &&
          localDay(s.startedAt) <= monday + 6)
        s.id,
  ];
  return weekInsights(
    monday: monday,
    today: today,
    settings: settings,
    firstUse: firstUse,
    sessions: sessions,
    sets: await (db.select(
      db.setLogs,
    )..where((x) => x.sessionId.isIn(ids))).get(),
    exercises: {for (final e in await db.select(db.exercises).get()) e.id: e},
    missed: await (db.select(
      db.missedSessions,
    )..where((m) => m.date.isBetweenValues(from, to))).get(),
    mornings: await (db.select(
      db.morningCheckins,
    )..where((m) => m.date.isBetweenValues(from, to))).get(),
    evenings: await (db.select(
      db.eveningCheckins,
    )..where((m) => m.date.isBetweenValues(from, to))).get(),
    supplements: await (db.select(
      db.supplementIntakes,
    )..where((m) => m.date.isBetweenValues(from, to))).get(),
    // A night ending on a date may start the evening before.
    health:
        await (db.select(db.healthRecords)..where(
              (h) =>
                  h.type.isIn(_recoveryTypes) &
                  h.date.isBetweenValues(
                    isoDate(dateOf(monday - baselineDays - 1)),
                    to,
                  ),
            ))
            .get(),
    rhoBySession: {for (final e in r.results.entries) e.key: e.value.rho},
  );
});

/// Insights (spec 04 §4.5): one week at a time; arrows step through weeks.
class InsightsScreen extends ConsumerStatefulWidget {
  const InsightsScreen({super.key});

  @override
  ConsumerState<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends ConsumerState<InsightsScreen> {
  /// Weeks back from the current one (0 = this week).
  int back = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final today = localDay(ref.read(clockProvider)());
    final monday = weekStartOf(today) - 7 * back;
    final settings = ref.watch(settingsProvider).value;
    final week = ref.watch(weekInsightsProvider(monday));
    final cal = settings == null
        ? null
        : localDay(DateTime.parse(settings.phases.calibrationStart));
    final n = cal == null ? null : experimentWeek(monday, cal);
    final phase = settings?.phases.phaseOn(dateOf(monday + 6));

    return Scaffold(
      appBar: settingsAppBar(context, 'Insights'),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          16,
          4,
          16,
          16 + MediaQuery.paddingOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                  key: const ValueKey('weekBack'),
                  tooltip: 'Previous week',
                  onPressed: () => setState(() => back++),
                  icon: const Icon(Icons.chevron_left),
                ),
                Expanded(
                  child: Column(
                    children: [
                      TileLabel(
                        [
                          if (back == 0) 'This week',
                          if (n != null) 'Week $n',
                          if (phase != null) phase.replaceAll('_', ' '),
                        ].join(' · '),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${shortDay(monday)} – ${shortDay(monday + 6)}',
                        key: const ValueKey('weekTitle'),
                        style: theme.textTheme.headlineSmall,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  key: const ValueKey('weekNext'),
                  tooltip: 'Next week',
                  onPressed: back == 0 ? null : () => setState(() => back--),
                  icon: const Icon(Icons.chevron_right),
                ),
              ],
            ),
            const SizedBox(height: kGapL - kGapS),
            switch (week) {
              AsyncData(:final value) => _Week(
                w: value,
                today: today,
                threshold: settings?.engineConfig.deloadThreshold,
              ),
              AsyncError(:final error) => Text('Could not load: $error'),
              _ => const Padding(
                padding: EdgeInsets.all(kGapL),
                child: Center(child: CircularProgressIndicator()),
              ),
            },
          ],
        ),
      ),
    );
  }
}

String _pct(double v, {bool signed = false}) {
  final s = (v * 100).toStringAsFixed(1);
  return signed && v > 0 ? '+$s %' : '$s %'.replaceFirst('-', '−');
}

String _muscle(String m) {
  final s = m.replaceAll('_', ' ');
  return s[0].toUpperCase() + s.substring(1);
}

const _weekdayShort = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

class _Week extends StatelessWidget {
  const _Week({required this.w, required this.today, this.threshold});
  final WeekInsights w;
  final Day today;
  final double? threshold;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodySmall?.copyWith(color: kGrey);
    // One tile per section (decision #46): a mono label, then the content.
    Widget section(String label, List<Widget> children, {String? trailing}) =>
        Padding(
          padding: const EdgeInsets.only(bottom: kGapS),
          child: Tile(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: TileLabel(label)),
                    if (trailing != null) TileLabel(trailing),
                  ],
                ),
                const SizedBox(height: kGapM),
                ...children,
              ],
            ),
          ),
        );
    Widget row(String label, String value, {String? k, Widget? dots}) =>
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Labels keep their width; long values wrap at the right.
                  Text(label),
                  const SizedBox(width: kGapM),
                  Expanded(
                    child: Text(
                      value,
                      key: k == null ? null : ValueKey(k),
                      textAlign: TextAlign.end,
                      style: theme.textTheme.labelLarge,
                    ),
                  ),
                ],
              ),
              if (dots != null) ...[const SizedBox(height: 6), dots],
            ],
          ),
        );
    String ratio(Ratio r) =>
        r.of == 0 ? '–' : '${r.n} of ${r.of} (${(r.share! * 100).round()} %)';
    // A ratio as dots: done white, the rest empty (up to 14 dots).
    Widget? ratioDots(Ratio r) => r.of == 0 || r.of > 14
        ? null
        : DotRow(
            [for (var i = 0; i < r.of; i++) i < r.n ? Dot.on : Dot.off],
            size: 8,
            gap: 5,
          );

    final missedDays = w.days.where((d) => d.status == DayStatus.missed);
    final maxHard = w.hardSets.values.fold(0, (a, b) => a > b ? a : b);

    return Column(
      key: const ValueKey('weekView'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        section(
          'Sessions',
          trailing:
              '${w.count(DayStatus.done)} / '
              '${w.days.where((d) => d.planned != null).length} done',
          [
            Row(
              children: [
                for (final d in w.days)
                  Expanded(
                    child: _DayCell(
                      d: d,
                      isToday: d.day == today,
                      // A day's check-ins can be added or corrected.
                      onTap: d.day > today
                          ? null
                          : () => Navigator.push(
                              context,
                              MaterialPageRoute<void>(
                                builder: (_) =>
                                    DayScreen(date: isoDate(dateOf(d.day))),
                              ),
                            ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: kGapM),
            Text(
              '${w.count(DayStatus.done)} done · '
              '${w.count(DayStatus.missed)} missed · '
              '${w.count(DayStatus.notLogged)} not logged',
              key: const ValueKey('sessionCounts'),
            ),
            for (final d in missedDays)
              Text(
                '${_weekdayShort[dateOf(d.day).weekday - 1]}: '
                '${missedReasons[d.missedReason] ?? 'no reason'}',
                style: muted,
              ),
            const SizedBox(height: 4),
            Text('Tap a day to add or correct its check-ins.', style: muted),
          ],
        ),

        section('Sets', [
          row(
            'Missed sets',
            w.missedSetRate == null
                ? '–'
                : '${w.missedSets} of ${w.workingSets} '
                      '(${_pct(w.missedSetRate!)})',
            k: 'missedSets',
          ),
          const SizedBox(height: kGapS),
          Text('Hard sets per muscle (RIR ≤ $hardSetMaxRir)', style: muted),
          const SizedBox(height: kGapS),
          if (w.hardSets.isEmpty) Text('–', style: muted),
          for (final e in w.hardSets.entries)
            Padding(
              key: ValueKey('hard-${e.key}'),
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  SizedBox(width: 104, child: Text(_muscle(e.key))),
                  // One dot per hard set (scaled down past 16).
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: DotRow(
                        [
                          for (
                            var i = 0;
                            i <
                                (maxHard <= 16
                                    ? e.value
                                    : (e.value * 16 / maxHard).round());
                            i++
                          )
                            Dot.on,
                        ],
                        size: 7,
                        gap: 4,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 32,
                    child: Text(
                      '${e.value}',
                      textAlign: TextAlign.end,
                      style: theme.textTheme.labelLarge,
                    ),
                  ),
                ],
              ),
            ),
        ]),

        section('Readiness', [
          if (w.readiness.isEmpty) Text('No finished sessions', style: muted),
          for (final s in w.readiness)
            row(
              '${_weekdayShort[dateOf(s.day).weekday - 1]} · '
              '${dayNames[s.trainingDay]}',
              s.deload
                  ? 'deload'
                  : s.rho == null
                  ? 'first session'
                  : _pct(s.rho!, signed: true),
            ),
          if (threshold != null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                '0 % = as expected from your trend. A deload week follows '
                'when the last 5 sessions average below ${_pct(threshold!)}.',
                style: muted,
              ),
            ),
        ]),

        section('Recovery', [
          Text('Week average vs the $baselineDays days before', style: muted),
          const SizedBox(height: kGapS),
          row(
            'Sleep',
            _versus(w.sleepMin, (v) => hoursMinutes(v.round()), (d) {
              final m = d.round();
              return '${m >= 0 ? '+' : '−'}${m.abs()} min';
            }),
            k: 'recSleep',
          ),
          row(
            'HRV',
            _versus(
              w.hrv,
              (v) => '${v.round()} ms',
              (d) => '${d >= 0 ? '+' : '−'}${d.abs().round()}',
            ),
            k: 'recHrv',
          ),
          row(
            'Resting HR',
            _versus(
              w.restingHr,
              (v) => '${v.round()} bpm',
              (d) => '${d >= 0 ? '+' : '−'}${d.abs().round()}',
            ),
            k: 'recRhr',
          ),
        ]),

        section('Adherence', [
          row(
            'Sessions',
            ratio(w.sessionsDone),
            k: 'adhSessions',
            dots: ratioDots(w.sessionsDone),
          ),
          row(
            'Morning check-ins',
            ratio(w.mornings),
            k: 'adhMorning',
            dots: ratioDots(w.mornings),
          ),
          row(
            'Evening check-ins',
            ratio(w.evenings),
            k: 'adhEvening',
            dots: ratioDots(w.evenings),
          ),
          row(
            'Supplements taken',
            ratio(w.supplements),
            k: 'adhSupps',
            dots: ratioDots(w.supplements),
          ),
          row(
            'Protein target hit',
            ratio(w.proteinYes),
            k: 'adhProtein',
            dots: ratioDots(w.proteinYes),
          ),
        ]),
      ],
    );
  }
}

String _versus(
  Versus v,
  String Function(double) value,
  String Function(double) diff,
) {
  if (v.week == null) return '–';
  final base = v.baseline == null
      ? 'no baseline yet'
      : '${value(v.baseline!)}, ${diff(v.diff!)}';
  return '${value(v.week!)} ($base)';
}

class _DayCell extends StatelessWidget {
  const _DayCell({required this.d, required this.isToday, this.onTap});
  final WeekDay d;
  final bool isToday;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // The same dots as Today's week tile (decision #46): done white, a
    // missed or unanswered training day red, today a ring. Red is
    // information, never a streak (spec 04 §2.8).
    final (dot, label) = switch (d.status) {
      DayStatus.done => (Dot.on, 'done'),
      DayStatus.missed => (Dot.alert, 'missed'),
      DayStatus.notLogged => (Dot.alert, 'not logged'),
      DayStatus.upcoming => (isToday ? Dot.open : Dot.planned, 'planned'),
      DayStatus.rest => (d.planned == null ? Dot.off : Dot.planned, 'rest'),
    };
    final weekday = _weekdayShort[dateOf(d.day).weekday - 1];
    return Semantics(
      label: '$weekday $label',
      button: onTap != null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          key: ValueKey('day-${isoDate(dateOf(d.day))}'),
          padding: const EdgeInsets.symmetric(vertical: kGapS),
          child: Column(
            children: [
              DotMark(dot, size: 16),
              const SizedBox(height: kGapS),
              Text(
                weekday.substring(0, 1),
                style: theme.textTheme.labelMedium?.copyWith(
                  color: isToday ? kWhite : kGrey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
