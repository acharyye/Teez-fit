import 'dart:math' as math;

import 'package:engine/engine.dart' show TrainingDay;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/settings.dart';
import '../../shared/format.dart';
import '../../shared/theme.dart';
import '../settings/settings_screen.dart';
import 'data_status_card.dart';
import 'evening_card.dart';
import 'missed_card.dart';
import 'periodic_card.dart';
import 'morning_card.dart';
import 'quick_log_card.dart';
import 'tiles.dart';

/// The evening check-in card shows from 19:00 (spec 04 §4.1), or earlier if
/// the evening reminder is set earlier.
const eveningCardFrom = 19 * 60;

/// The missed-session card shows after 21:00 on a training day (spec 04 §4.1).
const missedCardFrom = 21 * 60;

/// Until 04:00 it is still the night before: a forgotten evening check-in
/// counts for the day before, and the morning check-in isn't shown yet.
const nightEndsAt = 4 * 60;

/// Today (spec 04 §4.1): cards in time order; a card disappears once done.
class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key, required this.onTrain});
  final VoidCallback onTrain;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(minuteTickProvider);
    final now = ref.read(clockProvider)();
    final today = isoDate(now);
    final yesterdayDt = DateTime(now.year, now.month, now.day - 1);
    final yesterday = isoDate(yesterdayDt);
    final minutes = now.hour * 60 + now.minute;

    final settings = ref.watch(settingsProvider).value;
    final morning = ref.watch(morningProvider(today));
    final missed = ref.watch(missedSinceProvider(yesterday)).value;
    final sessionDates = ref.watch(sessionDatesSinceProvider(yesterday)).value;
    final firstUse = ref.watch(firstUseProvider).value;
    // The rotation continues from the last workout before each day (#45).
    final lastBefore = {
      for (final date in [yesterday, today])
        date: ref.watch(lastWorkoutBeforeProvider(date)),
    };
    final eveningDate =
        minutes >=
            math.min(
              eveningCardFrom,
              settings?.reminders.evening ?? eveningCardFrom,
            )
        ? today
        : (minutes < nightEndsAt ? yesterday : null);
    final evening = eveningDate == null
        ? null
        : ref.watch(eveningProvider(eveningDate));

    if (settings == null ||
        missed == null ||
        sessionDates == null ||
        lastBefore.values.any((v) => !v.hasValue)) {
      return Scaffold(
        appBar: settingsAppBar(context, 'Today'),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final missedDates = {for (final m in missed) m.date};

    // Training days without a session or a missed record: yesterday, and
    // today after 21:00 (spec 04 §4.1). Never before the first app use.
    TrainingDay? due(DateTime d, String date) =>
        settings.plannedOn(d, lastDone: lastBefore[date]!.value);
    final missedDue = <(DateTime, String)>[
      for (final (d, date) in [(yesterdayDt, yesterday), (now, today)])
        if (due(d, date) != null &&
            !sessionDates.contains(date) &&
            !missedDates.contains(date) &&
            firstUse != null &&
            date.compareTo(firstUse) >= 0 &&
            (date != today ||
                minutes >= math.min(missedCardFrom, settings.reminders.missed)))
          (d, date),
    ];

    final workoutDone =
        sessionDates.contains(today) &&
            ref.watch(activeSessionProvider).value == null ||
        missedDates.contains(today);

    // A tile grid (decision #46): what needs an answer first, then the
    // day's numbers. Gaps come from the column, so hidden tiles leave none.
    final tiles = <Widget>[
      if (minutes >= nightEndsAt && morning.hasValue && morning.value == null)
        MorningCard(date: today),
      if (!workoutDone) WorkoutTile(onTrain: onTrain),
      for (final (d, date) in missedDue)
        MissedCard(date: date, day: due(d, date)!, isToday: date == today),
      const TilePair(WeightTile(), ProteinTile()),
      const QuickLogCard(),
      if (evening != null && evening.hasValue && evening.value == null)
        EveningCard(date: eveningDate!, settings: settings),
      const WeekTile(),
      const TilePair(StepsTile(), SleepTile()),
      const PeriodicCard(),
      const DataStatusCard(),
    ];
    return Scaffold(
      appBar: settingsAppBar(context, 'Today', label: dayLabel(now)),
      // A Column, not a lazy ListView: the tiles keep their state (chips
      // already chosen) while scrolled out of view.
      body: SingleChildScrollView(
        key: const ValueKey('todayList'),
        padding: EdgeInsets.fromLTRB(
          16,
          4,
          16,
          16 + MediaQuery.paddingOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < tiles.length; i++) ...[
              if (i > 0) const SizedBox(height: kGapS),
              tiles[i],
            ],
          ],
        ),
      ),
    );
  }
}
