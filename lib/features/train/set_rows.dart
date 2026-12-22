import 'dart:async';

import 'package:engine/engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../data/database.dart';
import '../../shared/theme.dart';
import '../../shared/widgets.dart';
import 'plan.dart';

/// What a row reports when the user checks it or edits a logged set.
class SetEntry {
  const SetEntry({required this.load, this.reps, this.rir, this.seconds});
  final double load;
  final int? reps;
  final int? rir;
  final int? seconds;
}

/// Actions from the swipe-left menu (spec 04 §4.3).
enum RowAction { dropSet, pain, note, amrap, normal, delete }

const _rirOptions = {0: '0', 1: '1', 2: '2', 3: '3', 4: '4', 5: '5+'};

String setLabel(PlannedSet s) {
  final side = switch (s.side) {
    'left' => ' · L',
    'right' => ' · R',
    _ => '',
  };
  return switch (s.type) {
    'warmup' => 'W${s.index}',
    'drop' => 'Drop',
    'amrap' => 'Set ${s.index}$side · AMRAP',
    _ => 'Set ${s.index}$side',
  };
}

/// Highest load the picker accepts (a typo guard for typed values).
const double kMaxLoad = 500;

/// A typed load: comma or point as the decimal mark, rounded to 0.01 kg.
/// Null when it isn't a number, is negative without [allowNegative], or is
/// above [kMaxLoad].
double? parseLoad(String text, {required bool allowNegative}) {
  final v = double.tryParse(text.trim().replaceAll(',', '.'));
  if (v == null || !v.isFinite) return null;
  if (v < 0 && !allowNegative) return null;
  if (v.abs() > kMaxLoad) return null;
  return double.parse(v.toStringAsFixed(2));
}

/// Load picker: ±Δ and ±5Δ buttons, and the value itself can be tapped to
/// type an exact load (owner, 24 Nov: machines and dumbbells don't always
/// match the increment; decision #43).
Future<double?> pickLoad(
  BuildContext context, {
  required double load,
  required double increment,
  required bool allowNegative,
  String Function(double)? label,
}) => showModalBottomSheet<double>(
  context: context,
  showDragHandle: true,
  isScrollControlled: true,
  builder: (ctx) => _LoadSheet(
    load: load,
    increment: increment,
    allowNegative: allowNegative,
    label: label,
  ),
);

class _LoadSheet extends StatefulWidget {
  const _LoadSheet({
    required this.load,
    required this.increment,
    required this.allowNegative,
    this.label,
  });
  final double load;
  final double increment;
  final bool allowNegative;
  final String Function(double)? label;

  @override
  State<_LoadSheet> createState() => _LoadSheetState();
}

class _LoadSheetState extends State<_LoadSheet> {
  late double? v = widget.load;
  late final field = TextEditingController(text: kg(widget.load));

  @override
  void dispose() {
    field.dispose();
    super.dispose();
  }

  void _step(double d) {
    final n = double.parse(((v ?? widget.load) + d).toStringAsFixed(2));
    if (!widget.allowNegative && n < 0) return;
    HapticFeedback.selectionClick();
    setState(() {
      v = n;
      field.text = kg(n);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final inc = widget.increment;
    final value = v;
    Widget b(String t, double d) => Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: OutlinedButton(
          key: ValueKey('load$t'),
          onPressed: () => _step(d),
          child: Text(t),
        ),
      ),
    );
    // The bodyweight label ("assist 5 kg", "+5 kg") says more than the bare
    // number in the field.
    final label = value == null ? null : widget.label?.call(value);
    final caption = label == '${kg(value ?? 0)} kg' ? null : label;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          kPage,
          0,
          kPage,
          kPage + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 200,
              child: TextField(
                key: const ValueKey('loadField'),
                controller: field,
                textAlign: TextAlign.center,
                style: theme.textTheme.displaySmall,
                keyboardType: TextInputType.numberWithOptions(
                  decimal: true,
                  signed: widget.allowNegative,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                    RegExp(widget.allowNegative ? r'[-0-9.,]' : r'[0-9.,]'),
                  ),
                ],
                decoration: InputDecoration(
                  suffixText: 'kg',
                  border: InputBorder.none,
                  isDense: true,
                  errorText: value == null ? 'Not a valid load' : null,
                ),
                onChanged: (t) => setState(
                  () => v = parseLoad(t, allowNegative: widget.allowNegative),
                ),
                onSubmitted: (_) {
                  if (v != null) Navigator.pop(context, v);
                },
              ),
            ),
            Text(
              caption ?? 'Tap the number to type it',
              key: const ValueKey('loadValue'),
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                b('−${kg(5 * inc)}', -5 * inc),
                b('−${kg(inc)}', -inc),
                b('+${kg(inc)}', inc),
                b('+${kg(5 * inc)}', 5 * inc),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                key: const ValueKey('loadDone'),
                onPressed: value == null
                    ? null
                    : () => Navigator.pop(context, value),
                child: const Text('Done'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The load on a set row's button: the number in dot digits and a small
/// unit, e.g. "42 kg", "+20 kg", "assist 5 kg" (one Text, so it reads as
/// one value).
Widget loadLabel(ExerciseDef def, double w) {
  final bw = def.cls == ExerciseClass.bodyweight;
  final (pre, number) = !bw
      ? ('', kg(w))
      : w < 0
      ? ('assist ', kg(-w))
      : ('+', kg(w));
  final unit = TextStyle(fontFamily: kFontMono, fontSize: 12, color: kGrey);
  return Text.rich(
    TextSpan(
      children: [
        if (pre.isNotEmpty) TextSpan(text: pre, style: unit),
        TextSpan(text: number, style: numberStyle(28)),
        TextSpan(text: ' kg', style: unit),
      ],
    ),
    maxLines: 1,
  );
}

String loadText(ExerciseDef def, double w) =>
    def.cls == ExerciseClass.bodyweight
    ? (w < 0 ? 'assist ${kg(-w)} kg' : '+${kg(w)} kg')
    : '${kg(w)} kg';

/// Wraps a row so that swiping left opens the action menu.
class _Swipe extends StatelessWidget {
  const _Swipe({
    required this.child,
    required this.onAction,
    required this.actions,
    required this.id,
  });
  final Widget child;
  final Set<RowAction> actions;
  final ValueChanged<RowAction> onAction;
  final String id;

  @override
  Widget build(BuildContext context) => Dismissible(
    key: ValueKey('swipe-$id'),
    direction: DismissDirection.endToStart,
    background: Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 16),
      color: Theme.of(context).colorScheme.secondaryContainer,
      child: const Icon(Icons.more_horiz),
    ),
    confirmDismiss: (_) async {
      final a = await showModalBottomSheet<RowAction>(
        context: context,
        showDragHandle: true,
        builder: (ctx) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (actions.contains(RowAction.dropSet))
                ListTile(
                  leading: const Icon(Icons.trending_down),
                  title: const Text('Add drop set'),
                  onTap: () => Navigator.pop(ctx, RowAction.dropSet),
                ),
              if (actions.contains(RowAction.amrap))
                ListTile(
                  leading: const Icon(Icons.flag),
                  title: const Text('Make this an AMRAP set'),
                  onTap: () => Navigator.pop(ctx, RowAction.amrap),
                ),
              if (actions.contains(RowAction.normal))
                ListTile(
                  leading: const Icon(Icons.outlined_flag),
                  title: const Text('Make this a normal set'),
                  onTap: () => Navigator.pop(ctx, RowAction.normal),
                ),
              if (actions.contains(RowAction.pain))
                ListTile(
                  leading: const Icon(Icons.healing),
                  title: const Text('Flag pain'),
                  onTap: () => Navigator.pop(ctx, RowAction.pain),
                ),
              if (actions.contains(RowAction.note))
                ListTile(
                  leading: const Icon(Icons.notes),
                  title: const Text('Note'),
                  onTap: () => Navigator.pop(ctx, RowAction.note),
                ),
              if (actions.contains(RowAction.delete))
                ListTile(
                  leading: const Icon(Icons.delete_outline),
                  title: const Text('Delete set'),
                  onTap: () => Navigator.pop(ctx, RowAction.delete),
                ),
            ],
          ),
        ),
      );
      if (a != null) onAction(a);
      return false;
    },
    child: child,
  );
}

/// A set row for classes R, U, B (spec 04 §4.3): the set's name on its own
/// line, then `[42 kg]  [−] 9 [+]  [✓]` and a row of RIR chips. The kg
/// button keeps a readable width on a 384 dp phone (owner, 19 Nov).
class RepSetRow extends StatefulWidget {
  const RepSetRow({
    super.key,
    required this.def,
    required this.planned,
    required this.logged,
    required this.onCheck,
    required this.onEdit,
    required this.onAction,
    this.rStar,
    this.rirAtLeast = false,
    this.onLoadChanged,
  });

  final ExerciseDef def;
  final PlannedSet planned;
  final SetLog? logged;
  final Future<void> Function(SetEntry) onCheck;
  final Future<void> Function(SetEntry) onEdit;
  final ValueChanged<RowAction> onAction;

  /// The prescription's target RIR, shown on working sets (owner, 22 Dec:
  /// see the target RIR next to the target load and reps).
  final int? rStar;

  /// Deload: stop at [rStar] or more.
  final bool rirAtLeast;

  /// The load of a set not yet logged changed (from, to): the card carries
  /// it to the later sets.
  final void Function(double from, double to)? onLoadChanged;

  @override
  State<RepSetRow> createState() => _RepSetRowState();
}

class _RepSetRowState extends State<RepSetRow> {
  late double load;
  late int reps;
  int? rir;
  bool busy = false;

  @override
  void initState() {
    super.initState();
    _reset();
  }

  @override
  void didUpdateWidget(RepSetRow old) {
    super.didUpdateWidget(old);
    if (widget.logged != null && widget.logged != old.logged) _reset();
    // A load carried over from an earlier set.
    if (widget.logged == null && widget.planned.load != old.planned.load) {
      load = widget.planned.load;
    }
  }

  void _reset() {
    final l = widget.logged;
    final p = widget.planned;
    load = l?.loadKg ?? p.load;
    reps = l?.reps ?? p.targetReps ?? p.suggestedReps ?? 8;
    rir = l?.rir;
  }

  bool get warmup => widget.planned.type == 'warmup';
  bool get done => widget.logged != null;

  Future<void> _changed() async {
    if (done) await widget.onEdit(SetEntry(load: load, reps: reps, rir: rir));
  }

  Future<void> _check() async {
    setState(() => busy = true);
    try {
      await widget.onCheck(SetEntry(load: load, reps: reps, rir: rir));
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final p = widget.planned;
    final key = '${p.type}-${p.index}-${p.side}';
    final canCheck = !busy && (warmup || p.type == 'drop' || rir != null);
    // An AMRAP set goes to failure, so it has no RIR target.
    final target = p.type == 'working' ? widget.rStar : null;
    final targetChip = target?.clamp(0, 5);
    final row = Container(
      color: p.isNewLoad
          ? scheme.tertiaryContainer.withValues(alpha: 0.35)
          : null,
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '${setLabel(p)}${p.isNewLoad ? ' · new load' : ''}'
                        .toUpperCase(),
                    style: kLabelStyle.copyWith(color: done ? kGrey : kWhite),
                  ),
                ),
                if (target != null)
                  Text(
                    'TARGET RIR $target${widget.rirAtLeast ? '+' : ''}',
                    key: ValueKey('rirTarget-$key'),
                    style: kLabelStyle.copyWith(color: done ? kGrey : kRed),
                  ),
              ],
            ),
          ),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: kTarget,
                  child: OutlinedButton(
                    key: ValueKey('load-$key'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: kGapS),
                    ),
                    onPressed: () async {
                      final v = await pickLoad(
                        context,
                        load: load,
                        increment: widget.def.increment,
                        allowNegative:
                            widget.def.cls == ExerciseClass.bodyweight,
                        label: (w) => loadText(widget.def, w),
                      );
                      if (v != null && v != load) {
                        final from = load;
                        setState(() => load = v);
                        if (!done) widget.onLoadChanged?.call(from, v);
                        await _changed();
                      }
                    },
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: loadLabel(widget.def, load),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: kGapS),
              NumberStepper(
                gap: 4,
                keyPrefix: 'reps-$key',
                value: reps,
                onChanged: (v) {
                  setState(() => reps = v.toInt());
                  _changed();
                },
              ),
              const SizedBox(width: kGapS),
              SizedBox(
                width: kTarget,
                height: kTarget,
                child: done
                    ? Center(
                        key: ValueKey('done-$key'),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: const BoxDecoration(
                            color: kWhite,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            color: kBlack,
                            size: 20,
                          ),
                        ),
                      )
                    : IconButton.filled(
                        key: ValueKey('check-$key'),
                        onPressed: canCheck ? _check : null,
                        icon: const Icon(Icons.check),
                      ),
              ),
            ],
          ),
          if (!warmup && p.type != 'drop')
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(
                children: [
                  SizedBox(
                    width: 44,
                    child: Text(
                      'RIR',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ),
                  Expanded(
                    child: ChoiceRow<int>(
                      keyPrefix: 'rir-$key',
                      options: _rirOptions,
                      selected: rir,
                      marked: targetChip,
                      allowClear: !done,
                      onSelected: (v) {
                        setState(() => rir = v);
                        _changed();
                      },
                    ),
                  ),
                ],
              ),
            ),
          if (widget.logged?.pain != null && widget.logged!.pain! > 0)
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Pain ${widget.logged!.pain}/10 · ${widget.logged!.painLocation ?? ''}',
                style: TextStyle(color: scheme.error),
              ),
            ),
        ],
      ),
    );
    return _Swipe(
      id: key,
      onAction: widget.onAction,
      actions: {
        if (!warmup) RowAction.dropSet,
        if (p.type == 'working' && widget.def.primary) RowAction.amrap,
        if (p.type == 'amrap' && !done) RowAction.normal,
        if (done) RowAction.pain,
        if (done) RowAction.note,
        if (done) RowAction.delete,
      },
      child: row,
    );
  }
}

/// A timed set (class T): a big stopwatch, then ✓ (spec 04 §4.3).
class TimedSetRow extends StatefulWidget {
  const TimedSetRow({
    super.key,
    required this.def,
    required this.planned,
    required this.logged,
    required this.onCheck,
    required this.onEdit,
    required this.onAction,
    this.onLoadChanged,
  });

  final ExerciseDef def;
  final PlannedSet planned;
  final SetLog? logged;
  final Future<void> Function(SetEntry) onCheck;
  final Future<void> Function(SetEntry) onEdit;
  final ValueChanged<RowAction> onAction;

  /// See [RepSetRow.onLoadChanged].
  final void Function(double from, double to)? onLoadChanged;

  @override
  State<TimedSetRow> createState() => _TimedSetRowState();
}

class _TimedSetRowState extends State<TimedSetRow> {
  late double load;
  late int seconds;
  DateTime? started;
  Timer? ticker;
  bool busy = false;

  @override
  void initState() {
    super.initState();
    load = widget.logged?.loadKg ?? widget.planned.load;
    seconds =
        widget.logged?.durationS ??
        widget.planned.targetTime ??
        widget.planned.suggestedReps ??
        45;
  }

  @override
  void didUpdateWidget(TimedSetRow old) {
    super.didUpdateWidget(old);
    if (widget.logged == null && widget.planned.load != old.planned.load) {
      load = widget.planned.load;
    }
  }

  @override
  void dispose() {
    ticker?.cancel();
    super.dispose();
  }

  void _toggle() {
    HapticFeedback.mediumImpact();
    if (started == null) {
      setState(() {
        started = DateTime.now();
        seconds = 0;
      });
      ticker = Timer.periodic(const Duration(milliseconds: 250), (_) {
        if (mounted) {
          setState(
            () => seconds = DateTime.now().difference(started!).inSeconds,
          );
        }
      });
    } else {
      ticker?.cancel();
      setState(() {
        seconds = DateTime.now().difference(started!).inSeconds;
        started = null;
      });
    }
  }

  Future<void> _changed() async {
    if (widget.logged != null) {
      await widget.onEdit(SetEntry(load: load, seconds: seconds));
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.planned;
    final key = '${p.type}-${p.index}-${p.side}';
    final done = widget.logged != null;
    final running = started != null;
    final scheme = Theme.of(context).colorScheme;
    return _Swipe(
      id: key,
      onAction: widget.onAction,
      actions: {
        if (done) RowAction.pain,
        if (done) RowAction.note,
        if (done) RowAction.delete,
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          children: [
            Row(
              children: [
                SizedBox(
                  width: 92,
                  child: Text(
                    setLabel(p),
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                Expanded(
                  child: OutlinedButton(
                    key: ValueKey('load-$key'),
                    onPressed: () async {
                      final v = await pickLoad(
                        context,
                        load: load,
                        increment: widget.def.increment,
                        allowNegative: false,
                      );
                      if (v != null && v != load) {
                        final from = load;
                        setState(() => load = v);
                        if (!done) widget.onLoadChanged?.call(from, v);
                        await _changed();
                      }
                    },
                    child: Text('${kg(load)} kg / hand'),
                  ),
                ),
                if (p.targetTime != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text('target ${p.targetTime} s'),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 72,
                    child: FilledButton.tonal(
                      key: ValueKey('stopwatch-$key'),
                      onPressed: done ? null : _toggle,
                      style: FilledButton.styleFrom(
                        backgroundColor: running ? scheme.errorContainer : null,
                      ),
                      child: Text(
                        running
                            ? 'Stop  ${mmss(Duration(seconds: seconds))}'
                            : 'Start',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                NumberStepper(
                  gap: 4,
                  keyPrefix: 'secs-$key',
                  value: seconds,
                  step: 5,
                  max: 300,
                  format: (v) => '${v.toInt()} s',
                  onChanged: running
                      ? (_) {}
                      : (v) {
                          setState(() => seconds = v.toInt());
                          _changed();
                        },
                ),
                const SizedBox(width: kGapS),
                SizedBox(
                  width: kTarget,
                  height: kTarget,
                  child: done
                      ? Icon(
                          Icons.check_circle,
                          color: scheme.primary,
                          size: 36,
                          key: ValueKey('done-$key'),
                        )
                      : IconButton.filled(
                          key: ValueKey('check-$key'),
                          onPressed: running || busy
                              ? null
                              : () async {
                                  setState(() => busy = true);
                                  try {
                                    await widget.onCheck(
                                      SetEntry(load: load, seconds: seconds),
                                    );
                                  } finally {
                                    if (mounted) setState(() => busy = false);
                                  }
                                },
                          icon: const Icon(Icons.check),
                        ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
