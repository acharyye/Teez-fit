import 'dart:async';

import 'package:drift/drift.dart' show OrderingTerm;
import 'package:engine/engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../app/providers.dart';
import '../../data/database.dart';
import '../../data/engine_bridge.dart';
import '../../shared/dots.dart';
import '../../shared/theme.dart';
import '../../shared/widgets.dart';
import 'exercise_card.dart';
import 'plan.dart';

/// The workout logger for the active session (spec 04 §4.3).
class SessionScreen extends ConsumerStatefulWidget {
  const SessionScreen({super.key, required this.session});
  final Session session;

  @override
  ConsumerState<SessionScreen> createState() => _SessionScreenState();
}

class _SessionScreenState extends ConsumerState<SessionScreen> {
  /// Prescriptions are fixed when the session opens (the engine only sees
  /// finished sessions, so they would not change anyway).
  Map<String, Prescription>? _prescriptions;
  final _expanded = <String>{};
  final _collapsed = <String>{};
  Timer? _ticker;
  String? _buzzedFor; // set id the rest-timer haptics fired for
  int _buzzLevel = 0;

  Session get session => widget.session;
  Day get day => localDay(session.startedAt);

  @override
  void initState() {
    super.initState();
    WakelockPlus.enable().catchError((_) {});
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    WakelockPlus.disable().catchError((_) {});
    super.dispose();
  }

  Prescription _prescription(Replay r, ExerciseDef def) =>
      _prescriptions!.putIfAbsent(
        def.id,
        () => r.engine.prescribe(def.id, day, deload: session.isDeload),
      );

  void _restHaptics(SetLog? last, Duration rest) {
    if (last == null) return;
    if (_buzzedFor != last.id) {
      _buzzedFor = last.id;
      _buzzLevel = 0;
    }
    // Soft vibration at 2:00 and 3:00 (spec 04 §4.3).
    if (_buzzLevel == 0 && rest.inSeconds >= 120) {
      _buzzLevel = 1;
      HapticFeedback.mediumImpact();
    } else if (_buzzLevel == 1 && rest.inSeconds >= 180) {
      _buzzLevel = 2;
      HapticFeedback.heavyImpact();
    }
  }

  @override
  Widget build(BuildContext context) {
    final replayAsync = ref.watch(replayProvider);
    final exercisesAsync = ref.watch(exercisesProvider);
    final sets =
        ref.watch(sessionSetsProvider(session.id)).value ?? const <SetLog>[];
    final skipped =
        ref.watch(skippedProvider(session.id)).value ??
        const <SkippedExercise>[];
    final subs =
        ref.watch(substitutionsProvider(session.id)).value ??
        const <Substitution>[];
    final r = replayAsync.value;
    final all = exercisesAsync.value;
    final now = ref.read(clockProvider)();

    final last = sets.isEmpty
        ? null
        : sets.reduce((a, b) => a.completedAt.isAfter(b.completedAt) ? a : b);
    final rest = last == null ? null : now.difference(last.completedAt);
    if (rest != null) _restHaptics(last, rest);
    final elapsed = now.difference(session.startedAt);
    final dayName = dayNames[TrainingDay.values.byName(session.plannedDay)]!;
    // AMRAP week (decision #34); never in a deload session.
    final amrapWeek =
        !session.isDeload &&
        (ref
                .watch(periodicStateProvider)
                .value
                ?.amrapWeekOn(session.startedAt.toLocal()) ??
            false);

    Widget body;
    if (r == null || all == null) {
      body = const Center(child: CircularProgressIndicator());
    } else {
      _prescriptions ??= {};
      final slots = sessionSlots(
        all,
        session.plannedDay,
        substitutions: subs,
        logged: {for (final x in sets) x.exerciseId},
        order: ref.watch(sessionOrderProvider(session.id)).value ?? const [],
      );
      final byId = {for (final e in all) e.id: e};
      // Program slots switched to another exercise after sets were logged.
      final switched = {
        for (final x in subs)
          if (slots.any((s) => s.exercise.id == x.plannedExerciseId))
            x.plannedExerciseId: byId[x.usedExerciseId]?.name ?? '',
      };
      final inSession = {for (final s in slots) s.exercise.id};
      bool isDone(Exercise e) {
        final def = r.defs[e.id]!;
        final n = sets
            .where(
              (s) =>
                  s.exerciseId == e.id &&
                  (s.setType == 'working' || s.setType == 'amrap'),
            )
            .length;
        return switched.containsKey(e.id) ||
            n >= workingRows(def, _prescription(r, def)).length ||
            skipped.any((s) => s.exerciseId == e.id);
      }

      final openIds = {
        for (final s in slots)
          if (!isDone(s.exercise)) s.exercise.id,
      };
      void move(String id, {bool toEnd = false}) => ref
          .read(repositoryProvider)
          .setOrder(
            session.id,
            moveCard(
              [for (final s in slots) s.exercise.id],
              id,
              open: openIds,
              toEnd: toEnd,
            ),
          );

      String? firstOpen;
      final cards = <Widget>[];
      for (final slot in slots) {
        final e = slot.exercise;
        final def = r.defs[e.id]!;
        final p = _prescription(r, def);
        final exSets = sets.where((s) => s.exerciseId == e.id).toList();
        final skip = skipped.where((s) => s.exerciseId == e.id).firstOrNull;
        final done = isDone(e);
        if (firstOpen == null && !done) firstOpen = e.id;
        final open =
            _expanded.contains(e.id) ||
            (e.id == firstOpen && !_collapsed.contains(e.id));
        cards.add(
          ExerciseCard(
            key: ValueKey('card-${e.id}'),
            session: session,
            exercise: e,
            def: def,
            prescription: p,
            sets: exSets,
            skipped: skip,
            expanded: open,
            plannedExerciseId: slot.plannedId,
            switchedTo: switched[e.id],
            inSession: inSession,
            onMoveNext: done || e.id == firstOpen ? null : () => move(e.id),
            onMoveEnd: done || slots.last.exercise.id == e.id
                ? null
                : () => move(e.id, toEnd: true),
            bodyweight: def.cls == ExerciseClass.bodyweight
                ? r.engine.bodyweightAverage(day)
                : null,
            amrapWeek: amrapWeek,
            onToggle: () => setState(() {
              if (open) {
                _expanded.remove(e.id);
                _collapsed.add(e.id);
              } else {
                _collapsed.remove(e.id);
                _expanded.add(e.id);
              }
            }),
          ),
        );
      }
      body = ListView(
        padding: const EdgeInsets.only(bottom: 120),
        children: [
          if (session.isDeload)
            const MaterialBanner(
              content: Text(
                'Deload week: −10% load, fewer sets, stop at RIR 3 or more.',
              ),
              leading: Icon(Icons.battery_charging_full),
              actions: [SizedBox.shrink()],
            ),
          if (rest != null && rest.inMinutes >= 10)
            MaterialBanner(
              content: const Text('No set for 10 min. Finish the workout?'),
              leading: const Icon(Icons.flag),
              actions: [
                TextButton(onPressed: _finish, child: const Text('Finish')),
              ],
            ),
          ...cards,
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 76,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TileLabel(session.isDeload ? 'Deload · workout' : 'Workout'),
            const SizedBox(height: 2),
            Text(dayName),
          ],
        ),
        actions: [
          Center(child: Text(mmss(elapsed), style: numberStyle(24))),
          PopupMenuButton<String>(
            onSelected: (v) {
              if (v == 'discard') _discard();
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'discard', child: Text('Discard workout')),
            ],
          ),
        ],
      ),
      body: body,
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
          child: Row(
            children: [
              // Rest timer (owner, 24 Nov): a red dot goes round once in
              // 2:00 like a seconds hand, one of 60 dots every 2 s, leaving
              // white dots behind; from 2:00 the whole ring is red.
              Builder(
                builder: (context) {
                  final ring = restRingState(rest);
                  return DotRing(
                    key: const ValueKey('restRing'),
                    diameter: 64,
                    count: 60,
                    filled: ring.filled,
                    hand: ring.hand,
                    alert: ring.allRed
                        ? {for (var i = 0; i < 60; i++) i}
                        : const {},
                  );
                },
              ),
              const SizedBox(width: kGapM),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const TileLabel('Rest'),
                    const SizedBox(height: 4),
                    Text(
                      rest == null ? '-:--' : mmss(rest),
                      key: const ValueKey('restTimer'),
                      style: numberStyle(
                        30,
                        color: rest == null ? kDim : kWhite,
                      ),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                key: const ValueKey('finish'),
                onPressed: _finish,
                icon: const Icon(Icons.flag_outlined),
                label: const Text('FINISH'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _discard() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Discard this workout?'),
        content: const Text('All sets of this session will be deleted.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Keep'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Discard'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref.read(repositoryProvider).discardSession(session.id);
    }
  }

  Future<void> _finish() async {
    final rpe = await showModalBottomSheet<int?>(
      context: context,
      showDragHandle: true,
      isDismissible: false,
      enableDrag: false,
      builder: (ctx) => _RpeSheet(),
    );
    if (rpe == -1 || !mounted) return; // cancelled
    final db = ref.read(databaseProvider);
    final repo = ref.read(repositoryProvider);
    final settings = await ref.read(settingsProvider.future);

    // Best Ê per exercise before this session, for "new best" in the summary.
    final before = <String, double>{};
    for (final o in await (db.select(
      db.algoOutputs,
    )..orderBy([(o) => OrderingTerm.asc(o.eHat)])).get()) {
      before[o.exerciseId] = o.eHat;
    }
    final sets = await (db.select(
      db.setLogs,
    )..where((s) => s.sessionId.equals(session.id))).get();
    await repo.finishSession(session.id, rpe: rpe);
    final r = await recomputeOutputs(db, settings);
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => SummaryDialog(
        result: r.results[session.id],
        sets: sets,
        defs: r.defs,
        bestBefore: before,
        next: {
          for (final x
              in r.results[session.id]?.exercises ?? const <ExerciseResult>[])
            x.exerciseId: r.engine.prescribe(x.exerciseId, day + 7),
        },
      ),
    );
  }
}

class _RpeSheet extends StatefulWidget {
  @override
  State<_RpeSheet> createState() => _RpeSheetState();
}

class _RpeSheetState extends State<_RpeSheet> {
  int? rpe;

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) Navigator.pop(context, -1);
    },
    child: SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(kPage, 0, kPage, kPage),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'How hard was the session? (RPE)',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(
              'Optional: 1 = very easy, 10 = maximal',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            ChoiceRow<int>(
              keyPrefix: 'rpe',
              options: {for (var i = 1; i <= 5; i++) i: '$i'},
              selected: rpe,
              onSelected: (v) => setState(() => rpe = v),
            ),
            const SizedBox(height: 8),
            ChoiceRow<int>(
              keyPrefix: 'rpe',
              options: {for (var i = 6; i <= 10; i++) i: '$i'},
              selected: rpe,
              onSelected: (v) => setState(() => rpe = v),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context, -1),
                  child: const Text('Back'),
                ),
                const Spacer(),
                FilledButton(
                  key: const ValueKey('finishConfirm'),
                  onPressed: () => Navigator.pop(context, rpe),
                  child: const Text('Finish'),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

/// Targets hit, load increases earned, new best Ê, next headlines
/// (spec 04 §4.3).
class SummaryDialog extends StatelessWidget {
  const SummaryDialog({
    super.key,
    required this.result,
    required this.sets,
    required this.defs,
    required this.bestBefore,
    required this.next,
  });

  final SessionResult? result;
  final List<SetLog> sets;
  final Map<String, ExerciseDef> defs;
  final Map<String, double> bestBefore;
  final Map<String, Prescription> next;

  @override
  Widget build(BuildContext context) {
    final withTarget = sets.where(
      (s) =>
          (s.setType == 'working' || s.setType == 'amrap') &&
          (s.targetReps != null || s.targetTimeS != null),
    );
    final hit = withTarget.where(
      (s) => s.targetReps != null
          ? (s.reps ?? 0) >= s.targetReps!
          : (s.durationS ?? 0) >= s.targetTimeS!,
    );
    final lines = <String>[];
    for (final x in result?.exercises ?? const <ExerciseResult>[]) {
      final def = defs[x.exerciseId]!;
      final n = next[x.exerciseId]!;
      if (x.events.any((e) => e.kind == EventKind.increase)) {
        lines.add('⬆ ${def.name}: ${n.reason.text}');
      }
      final prev = bestBefore[x.exerciseId];
      if (prev != null && x.eHat > prev && def.cls != ExerciseClass.timed) {
        lines.add(
          '★ ${def.name}: new best e1RM trend ${x.eHat.toStringAsFixed(1)} kg',
        );
      }
    }
    return AlertDialog(
      title: const Text('Workout saved'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Targets hit: ${hit.length} of ${withTarget.length} sets',
              key: const ValueKey('targetsHit'),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (result?.deloadWeekDecided != null)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text(
                  'Readiness has been low for 5 sessions: next week is a deload week.',
                ),
              ),
            const SizedBox(height: 8),
            for (final l in lines)
              Padding(padding: const EdgeInsets.only(top: 4), child: Text(l)),
            const SizedBox(height: 12),
            Text('Next time', style: Theme.of(context).textTheme.titleSmall),
            for (final e in next.entries)
              Text(
                '${defs[e.key]!.name}: ${prescriptionLine(defs[e.key]!, e.value)}',
              ),
          ],
        ),
      ),
      actions: [
        FilledButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Done'),
        ),
      ],
    );
  }
}
