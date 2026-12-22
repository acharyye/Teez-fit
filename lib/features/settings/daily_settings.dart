import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../app/providers.dart';
import '../../data/settings.dart';
import '../../shared/theme.dart';
import '../train/plan.dart' show dayNames;
import '../../shared/widgets.dart';

const weekdayNames = {
  DateTime.monday: 'Mon',
  DateTime.tuesday: 'Tue',
  DateTime.wednesday: 'Wed',
  DateTime.thursday: 'Thu',
  DateTime.friday: 'Fri',
  DateTime.saturday: 'Sat',
  DateTime.sunday: 'Sun',
};

/// Reminder switch and times (spec 04 §4.6, §5). Times use the clock dial.
class RemindersSection extends ConsumerWidget {
  const RemindersSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider).value;
    if (s == null) return const SizedBox.shrink();
    final r = s.reminders;
    final db = ref.read(databaseProvider);
    final rotates = s.rotatesOn(ref.read(clockProvider)());
    void save(ReminderTimes v) => db.saveSettings(s.copyWith(reminders: v));

    Widget time(String label, int minutes, ReminderTimes Function(int) set) =>
        ListTile(
          key: ValueKey('reminder-$label'),
          contentPadding: EdgeInsets.zero,
          enabled: r.enabled,
          title: Text(label),
          trailing: Text(
            hhmm(minutes),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          onTap: () async {
            final t = await showTimePicker(
              context: context,
              initialTime: TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60),
            );
            if (t != null) save(set(t.hour * 60 + t.minute));
          },
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SwitchListTile(
          key: const ValueKey('remindersOn'),
          contentPadding: EdgeInsets.zero,
          title: Text(
            'Reminders',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          subtitle: const Text('At most 3 a day'),
          value: r.enabled,
          onChanged: (v) => save(r.copyWith(enabled: v)),
        ),
        time('Morning check-in', r.morning, (m) => r.copyWith(morning: m)),
        time('Evening check-in', r.evening, (m) => r.copyWith(evening: m)),
        time('Missed session', r.missed, (m) => r.copyWith(missed: m)),
        const SizedBox(height: kGapS),
        Text(
          'On a training day with no session, the evening and missed-session '
          'reminders come as one notification.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: kGapM),
        Text(
          'Training reminder',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        Text(
          'Optional, per training day; skipped once the session is started.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        // Per training weekday; the workout name only while the week-1 plan
        // applies (after it the rotation decides, decision #45).
        for (final e in [
          for (final k
              in (rotates ? s.trainingDays : s.schedule.keys).toList()..sort())
            MapEntry(k, rotates ? null : s.schedule[k]),
        ])
          ListTile(
            key: ValueKey('trainingReminder-${e.key}'),
            contentPadding: EdgeInsets.zero,
            enabled: r.enabled,
            title: Text(
              e.value == null
                  ? weekdayNames[e.key]!
                  : '${weekdayNames[e.key]} · ${dayNames[e.value]}',
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  r.training[e.key] == null ? 'Off' : hhmm(r.training[e.key]!),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                if (r.training[e.key] != null)
                  IconButton(
                    key: ValueKey('trainingOff-${e.key}'),
                    tooltip: 'Turn off',
                    onPressed: r.enabled
                        ? () => save(
                            r.copyWith(
                              training: {...r.training}..remove(e.key),
                            ),
                          )
                        : null,
                    icon: const Icon(Icons.close),
                  ),
              ],
            ),
            onTap: () async {
              final m = r.training[e.key] ?? 17 * 60;
              final t = await showTimePicker(
                context: context,
                initialTime: TimeOfDay(hour: m ~/ 60, minute: m % 60),
              );
              if (t != null) {
                save(
                  r.copyWith(
                    training: {...r.training, e.key: t.hour * 60 + t.minute},
                  ),
                );
              }
            },
          ),
      ],
    );
  }
}

/// The supplement stack (spec 02 §3): name, dose, unit, daily or weekly.
class SupplementsSection extends ConsumerWidget {
  const SupplementsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider).value;
    if (s == null) return const SizedBox.shrink();
    final db = ref.read(databaseProvider);
    final theme = Theme.of(context);

    Future<void> edit(Supplement? x) async {
      final r = await showModalBottomSheet<_EditResult>(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        builder: (_) => _SupplementSheet(initial: x),
      );
      if (r == null) return;
      final list = [...s.supplements];
      final i = x == null ? -1 : list.indexWhere((e) => e.id == x.id);
      if (r.delete) {
        if (i >= 0) list.removeAt(i);
      } else if (i >= 0) {
        list[i] = r.value!;
      } else {
        list.add(r.value!);
      }
      await db.saveSettings(s.copyWith(supplements: list));
    }

    String schedule(Supplement x) => !x.weekly
        ? 'daily'
        : (x.weekday == null
              ? 'weekly · day not set, not asked yet'
              : 'weekly · ${weekdayNames[x.weekday]}');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Supplements', style: theme.textTheme.titleMedium),
        const SizedBox(height: kGapS),
        for (final x in s.supplements)
          ListTile(
            key: ValueKey('supplement-${x.id}'),
            contentPadding: EdgeInsets.zero,
            title: Text(x.name),
            subtitle: Text(
              '${x.doseText.isEmpty ? 'dose not set' : x.doseText} · ${schedule(x)}',
            ),
            trailing: const Icon(Icons.edit),
            onTap: () => edit(x),
          ),
        TextButton.icon(
          key: const ValueKey('supplementAdd'),
          onPressed: () => edit(null),
          icon: const Icon(Icons.add),
          label: const Text('Add supplement'),
        ),
      ],
    );
  }
}

class _EditResult {
  const _EditResult(this.value, {this.delete = false});
  final Supplement? value;
  final bool delete;
}

class _SupplementSheet extends StatefulWidget {
  const _SupplementSheet({this.initial});
  final Supplement? initial;

  @override
  State<_SupplementSheet> createState() => _SupplementSheetState();
}

class _SupplementSheetState extends State<_SupplementSheet> {
  late final name = TextEditingController(text: widget.initial?.name);
  late final dose = TextEditingController(
    text: widget.initial?.dose == null ? '' : kg(widget.initial!.dose!),
  );
  late final unit = TextEditingController(text: widget.initial?.unit);
  late bool weekly = widget.initial?.weekly ?? false;
  late int? weekday = widget.initial?.weekday;

  @override
  void dispose() {
    name.dispose();
    dose.dispose();
    unit.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: EdgeInsets.fromLTRB(
        kPage,
        0,
        kPage,
        kPage + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            key: const ValueKey('suppName'),
            controller: name,
            decoration: const InputDecoration(labelText: 'Name'),
          ),
          const SizedBox(height: kGapM),
          Row(
            children: [
              Expanded(
                child: TextField(
                  key: const ValueKey('suppDose'),
                  controller: dose,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(labelText: 'Dose'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  key: const ValueKey('suppUnit'),
                  controller: unit,
                  decoration: const InputDecoration(
                    labelText: 'Unit (g, mg, IU…)',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: kGapL - kGapS),
          ChoiceRow<bool>(
            label: 'Schedule',
            allowClear: false,
            options: const {false: 'Daily', true: 'Weekly'},
            selected: weekly,
            onSelected: (v) => setState(() => weekly = v!),
          ),
          if (weekly) ...[
            const SizedBox(height: kGapM),
            ChoiceRow<int>(
              label: 'Day',
              keyPrefix: 'suppDay',
              options: weekdayNames,
              selected: weekday,
              onSelected: (v) => setState(() => weekday = v),
            ),
          ],
          const SizedBox(height: kGapL - kGapS),
          Row(
            children: [
              if (widget.initial != null)
                TextButton(
                  onPressed: () => Navigator.pop(
                    context,
                    const _EditResult(null, delete: true),
                  ),
                  child: const Text('Remove'),
                ),
              const Spacer(),
              FilledButton(
                key: const ValueKey('suppSave'),
                onPressed: _save,
                child: const Text('Save'),
              ),
            ],
          ),
        ],
      ),
    ),
  );

  void _save() {
    final n = name.text.trim();
    if (n.isEmpty) return;
    final d = double.tryParse(dose.text.trim().replaceAll(',', '.'));
    final u = unit.text.trim();
    Navigator.pop(
      context,
      _EditResult(
        Supplement(
          id: widget.initial?.id ?? const Uuid().v4(),
          name: n,
          dose: d,
          unit: u.isEmpty ? null : u,
          weekly: weekly,
          weekday: weekly ? weekday : null,
        ),
      ),
    );
  }
}
