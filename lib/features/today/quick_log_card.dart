import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/daily_repository.dart';
import '../../data/settings.dart';
import '../../shared/dots.dart';
import '../../shared/theme.dart';
import '../../shared/widgets.dart';

const caffeineTypes = {
  'coffee': 'Coffee',
  'espresso': 'Espresso',
  'energy_drink': 'Energy drink',
  'pre_workout': 'Pre-workout',
  'other': 'Other',
};

String _clock(DateTime t) => hhmm(t.hour * 60 + t.minute);

/// Quick log (spec 04 §4.1): Coffee now (one tap = 1 cup of coffee), Meal now
/// and Snack now (one tap each). Holding a button opens the entry sheet
/// (type, cups, time) for something logged late; tapping a logged entry
/// changes its time or deletes it (decision #41).
class QuickLogCard extends ConsumerWidget {
  const QuickLogCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.read(clockProvider)();
    final date = isoDate(now);
    final cups = ref.watch(caffeineProvider(date)).value ?? const [];
    final meals = ref.watch(mealsProvider(date)).value ?? const [];
    final theme = Theme.of(context);
    final nCups = cups.fold<int>(0, (a, c) => a + c.amount);
    final entries = [
      for (final c in cups)
        _Entry(
          id: c.id,
          kind: 'coffee',
          at: c.at.toLocal(),
          type: c.type,
          cups: c.amount,
        ),
      for (final m in meals)
        _Entry(id: m.id, kind: 'meal', at: m.at.toLocal(), size: m.size),
    ]..sort((a, b) => a.at!.compareTo(b.at!));
    final nMeals = meals.where((m) => m.size == 'meal').length;
    final nSnacks = meals.where((m) => m.size == 'snack').length;
    String count(int n, String one, String many) =>
        n == 0 ? 'none yet' : '$n ${n == 1 ? one : many}';
    final summary = Text(
      entries.isEmpty
          ? 'Tap = now. Hold to set type, cups or the time.'
          : '${cups.isEmpty ? '' : 'Today: $nCups ${nCups == 1 ? 'cup' : 'cups'} · '}'
                'Tap an entry to change its time.',
      key: const ValueKey('quickLogSummary'),
      style: theme.textTheme.bodySmall?.copyWith(color: kGrey),
    );
    // Three square tiles (decision #46); logged entries below them.
    return Column(
      key: const ValueKey('quickLogCard'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: _QuickButton(
                key: const ValueKey('coffeeNow'),
                icon: Icons.coffee_outlined,
                label: 'Coffee',
                count: count(nCups, 'cup', 'cups'),
                onTap: () => _log(context, ref, const _Entry.coffee()),
                onLongPress: () =>
                    _details(context, ref, const _Entry.coffee()),
              ),
            ),
            const SizedBox(width: kGapS),
            Expanded(
              child: _QuickButton(
                key: const ValueKey('mealNow'),
                icon: Icons.restaurant_outlined,
                label: 'Meal',
                count: count(nMeals, 'meal', 'meals'),
                onTap: () => _log(context, ref, const _Entry.meal('meal')),
                onLongPress: () =>
                    _details(context, ref, const _Entry.meal('meal')),
              ),
            ),
            const SizedBox(width: kGapS),
            Expanded(
              child: _QuickButton(
                key: const ValueKey('snackNow'),
                icon: Icons.bakery_dining_outlined,
                label: 'Snack',
                count: count(nSnacks, 'snack', 'snacks'),
                onTap: () => _log(context, ref, const _Entry.meal('snack')),
                onLongPress: () =>
                    _details(context, ref, const _Entry.meal('snack')),
              ),
            ),
          ],
        ),
        const SizedBox(height: kGapS),
        if (entries.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: summary,
          )
        else
          Tile(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: kGapS,
                  runSpacing: kGapS,
                  children: [
                    for (final e in entries)
                      ActionChip(
                        key: ValueKey('entry-${e.id}'),
                        label: Text('${e.label} · ${_clock(e.at!)}'),
                        onPressed: () => _details(context, ref, e),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                summary,
              ],
            ),
          ),
      ],
    );
  }

  /// Logs a new entry ([e.at] null = now) with an Undo bar.
  Future<void> _log(BuildContext context, WidgetRef ref, _Entry e) async {
    final repo = ref.read(dailyRepositoryProvider);
    final messenger = ScaffoldMessenger.of(context);
    final at = e.at ?? repo.now();
    final String id;
    if (e.kind == 'coffee') {
      id = await repo.logCaffeine(cups: e.cups, type: e.type, at: e.at);
    } else {
      id = await repo.logMeal(e.size, at: e.at);
    }
    final yesterday = isoDate(at) != isoDate(repo.now()) ? ' yesterday' : '';
    _undoBar(
      messenger,
      '${e.label} logged at ${_clock(at)}$yesterday',
      () => e.kind == 'coffee' ? repo.deleteCaffeine(id) : repo.deleteMeal(id),
    );
  }

  /// The entry sheet: for a new entry ([e.id] null, opened by holding a
  /// button) or a logged one (tapped chip: save changes or delete).
  Future<void> _details(BuildContext context, WidgetRef ref, _Entry e) async {
    HapticFeedback.mediumImpact();
    final repo = ref.read(dailyRepositoryProvider);
    final messenger = ScaffoldMessenger.of(context);
    final r = await showModalBottomSheet<_Entry>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => _EntrySheet(entry: e, now: repo.now),
    );
    if (r == null || !context.mounted) return;
    if (e.id == null) return _log(context, ref, r);
    final id = e.id!;
    if (r.deleted) {
      e.kind == 'coffee'
          ? await repo.deleteCaffeine(id)
          : await repo.deleteMeal(id);
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text('${e.label} deleted'), persist: false),
        );
      return;
    }
    if (e.kind == 'coffee') {
      await repo.editCaffeine(id, at: r.at!, cups: r.cups, type: r.type);
    } else {
      await repo.editMeal(id, at: r.at!, size: r.size);
    }
  }

  void _undoBar(
    ScaffoldMessengerState messenger,
    String text,
    VoidCallback undo,
  ) {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(text),
          persist: false, // an Undo bar must not stay over buttons
          action: SnackBarAction(label: 'Undo', onPressed: undo),
        ),
      );
  }
}

/// A quick-log entry, new ([id] null) or logged.
class _Entry {
  const _Entry({
    this.id,
    required this.kind,
    this.at,
    this.type = 'coffee',
    this.cups = 1,
    this.size = 'meal',
    this.deleted = false,
  });
  const _Entry.coffee() : this(kind: 'coffee');
  const _Entry.meal(String size) : this(kind: 'meal', size: size);

  final String? id;

  /// coffee (caffeine_events) or meal (meal_events).
  final String kind;

  /// null = now (a new entry whose time wasn't changed).
  final DateTime? at;
  final String type;
  final int cups;
  final String size;
  final bool deleted;

  String get label => kind == 'coffee'
      ? '${caffeineTypes[type]}${cups > 1 ? ' ×$cups' : ''}'
      : (size == 'meal' ? 'Meal' : 'Snack');
}

class _QuickButton extends StatelessWidget {
  const _QuickButton({
    super.key,
    required this.icon,
    required this.label,
    required this.count,
    required this.onTap,
    this.onLongPress,
  });

  final IconData icon;
  final String label;
  final String count;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: '$label now, $count today',
    excludeSemantics: true,
    child: Tile(
      height: 112,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      onLongPress: onLongPress,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 26),
          const SizedBox(height: 10),
          TileLabel(label, color: kWhite),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              count,
              maxLines: 1,
              style: Theme.of(context).textTheme.labelSmall
                  ?.copyWith(color: kGrey),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Type and cups (coffee) or meal/snack, and the time; then Log, or for a
/// logged entry Save or Delete.
class _EntrySheet extends StatefulWidget {
  const _EntrySheet({required this.entry, required this.now});

  final _Entry entry;
  final DateTime Function() now;

  @override
  State<_EntrySheet> createState() => _EntrySheetState();
}

class _EntrySheetState extends State<_EntrySheet> {
  late String type = widget.entry.type;
  late int cups = widget.entry.cups;
  late String size = widget.entry.size;
  late DateTime? at = widget.entry.at;

  bool get isNew => widget.entry.id == null;

  _Entry result({bool deleted = false}) => _Entry(
    id: widget.entry.id,
    kind: widget.entry.kind,
    at: at,
    type: type,
    cups: cups,
    size: size,
    deleted: deleted,
  );

  Future<void> pickTime() async {
    final now = widget.now();
    final shown = at ?? now;
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: shown.hour, minute: shown.minute),
    );
    if (t != null) setState(() => at = pastTime(t.hour * 60 + t.minute, now));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final now = widget.now();
    final shown = at ?? now;
    final yesterday = isoDate(shown) != isoDate(now);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(kPage, 0, kPage, kPage),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.entry.kind == 'coffee') ...[
              ChoiceRow<String>(
                label: 'Type',
                keyPrefix: 'caffeine',
                expand: false,
                allowClear: false,
                options: caffeineTypes,
                selected: type,
                onSelected: (v) => setState(() => type = v!),
              ),
              const SizedBox(height: kGapM),
              Row(
                children: [
                  Text('Cups', style: theme.textTheme.labelLarge),
                  const Spacer(),
                  NumberStepper(
                    keyPrefix: 'cups',
                    value: cups,
                    min: 1,
                    max: 6,
                    onChanged: (v) => setState(() => cups = v.toInt()),
                  ),
                ],
              ),
            ] else
              ChoiceRow<String>(
                keyPrefix: 'size',
                allowClear: false,
                options: const {'meal': 'Meal', 'snack': 'Snack'},
                selected: size,
                onSelected: (v) => setState(() => size = v!),
              ),
            const SizedBox(height: kGapS),
            ListTile(
              key: const ValueKey('entryTime'),
              contentPadding: EdgeInsets.zero,
              title: Text('Time', style: theme.textTheme.labelLarge),
              // Kept after a change so the sheet doesn't jump.
              subtitle: isNew
                  ? Text(
                      at == null
                          ? 'Now; tap if you had it earlier'
                          : 'Tap to change',
                    )
                  : null,
              trailing: Text(
                '${yesterday ? 'yesterday ' : ''}${_clock(shown)}',
                key: const ValueKey('entryTimeValue'),
                style: theme.textTheme.titleLarge,
              ),
              onTap: pickTime,
            ),
            const SizedBox(height: kGapM),
            Row(
              children: [
                if (!isNew) ...[
                  TextButton(
                    key: const ValueKey('entryDelete'),
                    onPressed: () =>
                        Navigator.pop(context, result(deleted: true)),
                    child: const Text('Delete'),
                  ),
                  const Spacer(),
                ],
                // A new entry: full-width Log, as before (#41).
                Expanded(
                  flex: isNew ? 1 : 0,
                  child: FilledButton(
                    key: const ValueKey('entrySave'),
                    // A logged entry keeps its time unless changed.
                    onPressed: () => Navigator.pop(context, result()),
                    child: Text(isNew ? 'Log' : 'Save'),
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
