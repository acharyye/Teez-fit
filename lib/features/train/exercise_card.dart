import 'package:drift/drift.dart' show Value;
import 'package:engine/engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/database.dart';
import '../../shared/dots.dart';
import '../../shared/theme.dart';
import '../../shared/widgets.dart';
import 'plan.dart';
import 'set_rows.dart';

const changeReasons = {
  'equipment_busy': 'Busy',
  'pain': 'Pain',
  'time': 'Time',
  'other': 'Other',
};

const painLocations = {
  'shoulder': 'Shoulder',
  'elbow': 'Elbow',
  'wrist': 'Wrist',
  'lower_back': 'Lower back',
  'knee': 'Knee',
  'hip': 'Hip',
  'other': 'Other',
};

/// One exercise of the session: prescription line and set rows.
class ExerciseCard extends ConsumerStatefulWidget {
  const ExerciseCard({
    super.key,
    required this.session,
    required this.exercise,
    required this.def,
    required this.prescription,
    required this.sets,
    required this.skipped,
    required this.expanded,
    required this.onToggle,
    required this.plannedExerciseId,
    this.bodyweight,
    this.amrapWeek = false,
    this.switchedTo,
    this.inSession = const {},
    this.onMoveNext,
    this.onMoveEnd,
  });

  final Session session;
  final Exercise exercise;
  final ExerciseDef def;
  final Prescription prescription;
  final List<SetLog> sets;
  final SkippedExercise? skipped;
  final bool expanded;
  final VoidCallback onToggle;

  /// The program slot (differs from [exercise] after a substitution).
  final String plannedExerciseId;

  /// 7-day average for class B (null if no weight is known yet).
  final double? bodyweight;

  /// AMRAP week (decision #34): the last working set of a primary lift
  /// starts out as an AMRAP set.
  final bool amrapWeek;

  /// Name of the exercise this program slot was switched to after sets
  /// were logged here; null otherwise.
  final String? switchedTo;

  /// Exercises already in this session (not offered as substitutes).
  final Set<String> inSession;

  /// "Do this next" / "Move to the end"; null hides the item.
  final VoidCallback? onMoveNext;
  final VoidCallback? onMoveEnd;

  @override
  ConsumerState<ExerciseCard> createState() => _ExerciseCardState();
}

class _ExerciseCardState extends ConsumerState<ExerciseCard> {
  int extraDrops = 0;

  /// "It is right" was answered for this exercise: don't ask again.
  bool typoConfirmed = false;

  String _draftKey(PlannedSet ps) =>
      '${widget.session.id}|${def.id}|${ps.index}|${ps.side}';

  /// The planned working rows with any changed loads applied.
  List<PlannedSet> _work(Map<String, double> drafts) => [
    for (final ps in workingRows(def, p))
      drafts[_draftKey(ps)] == null ? ps : ps.withLoad(drafts[_draftKey(ps)]!),
  ];

  /// The prescribed load of a working set, before any change by the user.
  double _prescribed(PlannedSet ps) => workingRows(def, p)
      .firstWhere(
        (x) => x.index == ps.index && x.side == ps.side,
        orElse: () => ps,
      )
      .load;

  /// A load changed on an open working set carries to the later open sets
  /// that had the same load (a planned heavier first set keeps its own).
  void _loadChanged(PlannedSet ps, double from, double to) {
    final work = _work(ref.read(loadDraftsProvider));
    final i = work.indexWhere((x) => x.index == ps.index && x.side == ps.side);
    ref.read(loadDraftsProvider.notifier).setAll({
      _draftKey(ps): to,
      for (final x in work.skip(i + 1))
        if (_match(x) == null && x.load == from) _draftKey(x): to,
    });
  }

  String _amrapKey(int index) => '${widget.session.id}|${def.id}|$index';

  /// AMRAP marks are kept outside the card, so they survive the card being
  /// scrolled out of the (lazy) session list.
  bool _isAmrap(int index, Map<String, bool> marks) =>
      marks[_amrapKey(index)] ??
      (widget.amrapWeek &&
          def.primary &&
          workingRows(def, p).lastOrNull?.index == index);

  void _setAmrap(int index, bool on) =>
      ref.read(amrapMarksProvider.notifier).set(_amrapKey(index), on);

  ExerciseDef get def => widget.def;
  Prescription get p => widget.prescription;

  List<SetLog> _logged(String type) =>
      widget.sets.where((s) => s.setType == type).toList()
        ..sort((a, b) => a.setIndex.compareTo(b.setIndex));

  SetLog? _match(PlannedSet ps) {
    for (final s in widget.sets) {
      final typeOk = ps.isWorking
          ? (s.setType == 'working' || s.setType == 'amrap')
          : s.setType == ps.type;
      if (typeOk && s.setIndex == ps.index && s.side == ps.side) return s;
    }
    return null;
  }

  int get doneWorking => widget.sets
      .where((s) => s.setType == 'working' || s.setType == 'amrap')
      .length;
  int get plannedWorking => workingRows(def, p).length;

  Future<bool> _confirmTypo(double load, PlannedSet ps) async {
    if (!ps.isWorking || ps.load == 0 || typoConfirmed) return true;
    // Against the prescription, not a load the user already changed.
    final planned = _prescribed(ps);
    if (planned == 0 || (load - planned).abs() / planned.abs() <= 0.3) {
      return true;
    }
    final ok =
        await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Typo?'),
            content: Text(
              '${loadText(def, load)} is more than 30% away from the '
              'prescribed ${loadText(def, planned)}.',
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
        ) ??
        false;
    if (ok) typoConfirmed = true;
    return ok;
  }

  Future<void> _check(PlannedSet ps, SetEntry e) async {
    if (!await _confirmTypo(e.load, ps)) return;
    final repo = ref.read(repositoryProvider);
    await repo.logSet(
      session: widget.session,
      exerciseId: def.id,
      setIndex: ps.index,
      setType: ps.isWorking && _isAmrap(ps.index, ref.read(amrapMarksProvider))
          ? 'amrap'
          : (ps.type == 'amrap' ? 'working' : ps.type),
      side: ps.side,
      loadKg: e.load,
      reps: e.reps,
      rir: e.rir,
      durationS: e.seconds,
      bwUsedKg: def.cls == ExerciseClass.bodyweight ? widget.bodyweight : null,
      targetLoadKg: ps.isWorking ? _prescribed(ps) : null,
      targetReps: ps.targetReps,
      targetTimeS: ps.targetTime,
    );
    // The draft row is now a logged row.
    if (mounted && ps.type == 'drop' && extraDrops > 0) {
      setState(() => extraDrops--);
    }
  }

  Future<void> _edit(SetLog s, SetEntry e) => ref
      .read(repositoryProvider)
      .updateSet(
        s,
        SetLogsCompanion(
          loadKg: Value(e.load),
          reps: Value(e.reps ?? s.reps),
          rir: Value(e.rir ?? s.rir),
          durationS: Value(e.seconds ?? s.durationS),
        ),
      );

  Future<void> _action(PlannedSet ps, SetLog? s, RowAction a) async {
    final repo = ref.read(repositoryProvider);
    switch (a) {
      case RowAction.dropSet:
        setState(() => extraDrops++);
      case RowAction.amrap:
        // The card's banner now says what to do.
        _setAmrap(ps.index, true);
      case RowAction.normal:
        _setAmrap(ps.index, false);
      case RowAction.delete:
        if (s != null) await repo.deleteSet(s.id);
      case RowAction.pain:
        if (s == null) return;
        final r = await _painSheet(s);
        if (r != null) {
          await repo.updateSet(
            s,
            SetLogsCompanion(pain: Value(r.$1), painLocation: Value(r.$2)),
          );
        }
      case RowAction.note:
        if (s == null) return;
        final note = await _noteDialog(s.note);
        if (note != null) {
          await repo.updateSet(
            s,
            SetLogsCompanion(note: Value(note.isEmpty ? null : note)),
          );
        }
    }
  }

  Future<(int, String?)?> _painSheet(SetLog s) {
    var pain = (s.pain ?? 0).toDouble();
    String? where = s.painLocation;
    return showModalBottomSheet<(int, String?)>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(kPage, 0, kPage, kPage),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pain ${pain.round()}/10',
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                Slider(
                  value: pain,
                  max: 10,
                  divisions: 10,
                  onChanged: (v) => set(() => pain = v),
                ),
                ChoiceRow<String>(
                  options: painLocations,
                  selected: where,
                  expand: false,
                  onSelected: (v) => set(() => where = v),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => Navigator.pop(ctx, (pain.round(), where)),
                    child: const Text('Save'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<String?> _noteDialog(String? initial) {
    final c = TextEditingController(text: initial);
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Note'),
        content: TextField(controller: c, autofocus: true, maxLines: 3),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, c.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _menu() async {
    final choice = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.skipped == null)
              ListTile(
                leading: const Icon(Icons.skip_next),
                title: const Text('Skip'),
                onTap: () => Navigator.pop(ctx, 'skip'),
              )
            else
              ListTile(
                leading: const Icon(Icons.undo),
                title: const Text('Undo skip'),
                onTap: () => Navigator.pop(ctx, 'unskip'),
              ),
            if (widget.onMoveNext != null)
              ListTile(
                key: const ValueKey('moveNext'),
                leading: const Icon(Icons.vertical_align_top),
                title: const Text('Do this next'),
                onTap: () => Navigator.pop(ctx, 'next'),
              ),
            if (widget.onMoveEnd != null)
              ListTile(
                key: const ValueKey('moveEnd'),
                leading: const Icon(Icons.vertical_align_bottom),
                title: const Text('Move to the end'),
                onTap: () => Navigator.pop(ctx, 'end'),
              ),
            // Also after sets were logged: the rest of the sets go to the
            // substitute (spec 04 §4.3).
            if (widget.plannedExerciseId == def.id && widget.switchedTo == null)
              ListTile(
                key: const ValueKey('substitute'),
                leading: const Icon(Icons.swap_horiz),
                title: Text(
                  widget.sets.isEmpty ? 'Substitute' : 'Switch for the rest',
                ),
                onTap: () => Navigator.pop(ctx, 'substitute'),
              ),
          ],
        ),
      ),
    );
    if (!mounted || choice == null) return;
    final repo = ref.read(repositoryProvider);
    switch (choice) {
      case 'skip':
        final reason = await _reasonSheet('Skip ${def.name}');
        if (reason != null) {
          await repo.skipExercise(
            widget.session,
            def.id,
            reason.isEmpty ? null : reason,
          );
        }
      case 'unskip':
        await repo.unskipExercise(widget.session.id, def.id);
      case 'substitute':
        await _substitute();
      case 'next':
        widget.onMoveNext?.call();
      case 'end':
        widget.onMoveEnd?.call();
    }
  }

  /// Returns '' for "no reason given", null for cancel.
  Future<String?> _reasonSheet(String title) => showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    builder: (ctx) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(kPage, 0, kPage, kPage),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(ctx).textTheme.titleLarge),
            const SizedBox(height: 12),
            ChoiceRow<String>(
              options: changeReasons,
              selected: null,
              onSelected: (v) => Navigator.pop(ctx, v ?? ''),
            ),
          ],
        ),
      ),
    ),
  );

  Future<void> _substitute() async {
    final all = await ref.read(exercisesProvider.future);
    if (!mounted) return;
    final used = await showModalBottomSheet<Exercise>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        builder: (ctx, scroll) => ListView(
          controller: scroll,
          children: [
            for (final e in all)
              if (!widget.inSession.contains(e.id) && e.cls == def.cls.name)
                ListTile(
                  title: Text(e.name),
                  subtitle: Text(dayNames[TrainingDay.values.byName(e.day)]!),
                  onTap: () => Navigator.pop(ctx, e),
                ),
          ],
        ),
      ),
    );
    if (used == null || !mounted) return;
    final reason = await _reasonSheet('Why substitute?');
    if (reason == null) return;
    await ref
        .read(repositoryProvider)
        .substitute(
          widget.session,
          def.id,
          used.id,
          reason.isEmpty ? null : reason,
        );
  }

  Widget _row(PlannedSet ps) {
    final s = _match(ps);
    final k = ValueKey('${def.id}-${ps.type}-${ps.index}-${ps.side}');
    if (def.cls == ExerciseClass.timed) {
      return TimedSetRow(
        key: k,
        def: def,
        planned: ps,
        logged: s,
        onCheck: (e) => _check(ps, e),
        onEdit: (e) => s == null ? Future.value() : _edit(s, e),
        onAction: (a) => _action(ps, s, a),
        onLoadChanged: ps.isWorking ? (a, b) => _loadChanged(ps, a, b) : null,
      );
    }
    return RepSetRow(
      key: k,
      def: def,
      planned: ps,
      logged: s,
      rStar: p.rStar,
      rirAtLeast: p.isDeload,
      onCheck: (e) => _check(ps, e),
      onEdit: (e) => s == null ? Future.value() : _edit(s, e),
      onAction: (a) => _action(ps, s, a),
      onLoadChanged: ps.isWorking ? (a, b) => _loadChanged(ps, a, b) : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final work = _work(ref.watch(loadDraftsProvider));
    final firstLoad = work.isEmpty ? 0.0 : work.first.load;
    // Warm-ups are not planned or logged (#55); rows logged before stay.
    final warmups = _logged('warmup');
    final drops = _logged('drop');
    final nDrop = drops.length + extraDrops;
    final skipped = widget.skipped != null;
    final marks = ref.watch(amrapMarksProvider);
    final amrapOpen = work.any(
      (ps) => _isAmrap(ps.index, marks) && _match(ps) == null,
    );

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: widget.onToggle,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 0, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          def.name.toUpperCase(),
                          style: kLabelStyle.copyWith(
                            fontSize: 13,
                            color: skipped ? kGrey : kWhite,
                            decoration: skipped
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        // Only the name (owner, 24 Nov): the load is in the
                        // set rows, and the prescription with its reason is
                        // on the Train tab before the start. A line appears
                        // only for a switch, a skip or a missing bodyweight.
                        if (widget.switchedTo != null || skipped)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              widget.switchedTo != null
                                  ? 'Switched to ${widget.switchedTo} after '
                                        '$doneWorking ${doneWorking == 1 ? 'set' : 'sets'}'
                                  : 'Skipped${widget.skipped!.reason == null ? '' : ' · ${changeReasons[widget.skipped!.reason] ?? widget.skipped!.reason}'}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: kGrey,
                              ),
                            ),
                          ),
                        if (def.cls == ExerciseClass.bodyweight &&
                            widget.bodyweight == null)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              'No bodyweight yet: add today\'s weight in Body',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.error,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  // Working sets as dots: done white, the next one a ring.
                  Semantics(
                    label: '$doneWorking of $plannedWorking sets done',
                    excludeSemantics: true,
                    child: DotRow(
                      [
                        for (var i = 0; i < plannedWorking; i++)
                          i < doneWorking
                              ? Dot.on
                              : i == doneWorking && widget.expanded
                              ? Dot.open
                              : Dot.off,
                      ],
                      size: 9,
                      gap: 5,
                    ),
                  ),
                  IconButton(
                    key: ValueKey('menu-${def.id}'),
                    onPressed: _menu,
                    icon: const Icon(Icons.more_vert),
                  ),
                ],
              ),
            ),
          ),
          if (widget.expanded && !skipped) ...[
            const Divider(height: 1),
            if (amrapOpen)
              Container(
                key: ValueKey('amrapBanner-${def.id}'),
                width: double.infinity,
                color: theme.colorScheme.secondaryContainer,
                padding: const EdgeInsets.symmetric(
                  horizontal: kGapM,
                  vertical: kGapS,
                ),
                child: const Text(
                  'Calibration set: go to failure. Predict your RIR first.',
                ),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                children: [
                  for (var i = 0; i < warmups.length; i++)
                    _row(
                      PlannedSet(
                        type: 'warmup',
                        index: i + 1,
                        side: 'both',
                        load: warmups[i].loadKg,
                      ),
                    ),
                  for (final ps in work)
                    _row(
                      _isAmrap(ps.index, marks)
                          ? PlannedSet(
                              type: 'amrap',
                              index: ps.index,
                              side: ps.side,
                              load: ps.load,
                              targetReps: ps.targetReps,
                              isNewLoad: ps.isNewLoad,
                            )
                          : ps,
                    ),
                  for (var i = 0; i < nDrop; i++)
                    _row(
                      PlannedSet(
                        type: 'drop',
                        index: i + 1,
                        side: 'both',
                        load: i < drops.length
                            ? drops[i].loadKg
                            : floorTo(0.75 * firstLoad, def.increment),
                        suggestedReps: 8,
                      ),
                    ),
                  if (def.dropSets > 0 || drops.isNotEmpty)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: () => setState(() => extraDrops++),
                        icon: const Icon(Icons.add),
                        label: const Text('Drop set'),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
