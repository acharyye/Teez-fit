import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/settings.dart';
import '../../shared/dots.dart';
import '../../shared/widgets.dart';

/// Asks for an optional free-text note (the only keyboard input, spec 04 §2).
Future<String?> askNote(BuildContext context, String? initial) {
  final c = TextEditingController(text: initial);
  return showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Note'),
      content: TextField(
        key: const ValueKey('noteField'),
        controller: c,
        autofocus: true,
        maxLines: 3,
        textCapitalization: TextCapitalization.sentences,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const ValueKey('noteOk'),
          onPressed: () => Navigator.pop(ctx, c.text.trim()),
          child: const Text('OK'),
        ),
      ],
    ),
  ).whenComplete(c.dispose);
}

/// Evening check-in (spec 04 §4.1, 02 §4.3): protein yes / partly / no and
/// the day's supplements, all pre-ticked. Two taps: an answer, then Done.
class EveningCard extends ConsumerStatefulWidget {
  const EveningCard({super.key, required this.date, required this.settings});

  /// The day the answers are about (yesterday until 04:00).
  final String date;
  final Settings settings;

  @override
  ConsumerState<EveningCard> createState() => _EveningCardState();
}

class _EveningCardState extends ConsumerState<EveningCard> {
  String? protein;
  final notTaken = <String>{};
  String? note;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final target = ref.watch(proteinTargetProvider);
    final day = DateTime.parse(widget.date);
    final supps = widget.settings.supplements
        .where((s) => s.scheduledOn(day))
        .toList();
    final isToday = widget.date == isoDate(ref.read(clockProvider)());
    return Card(
      key: const ValueKey('eveningCard'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isToday ? 'Evening check-in' : 'Evening check-in · yesterday',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            ChoiceRow<String>(
              label: target == null
                  ? 'Protein target hit?'
                  : 'Protein ≈ $target g ${isToday ? 'today' : 'yesterday'}?',
              keyPrefix: 'protein',
              options: const {'yes': 'Yes', 'partly': 'Partly', 'no': 'No'},
              selected: protein,
              onSelected: (v) => setState(() => protein = v),
            ),
            if (target == null)
              Text(
                'The gram target appears after 3 weigh-ins in a week.',
                style: theme.textTheme.bodySmall,
              ),
            if (supps.isNotEmpty) ...[
              const SizedBox(height: 10),
              const TileLabel('Supplements taken'),
              const SizedBox(height: 4),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final s in supps)
                    FilterChip(
                      key: ValueKey('supp-${s.id}'),
                      label: Text(
                        s.doseText.isEmpty ? s.name : '${s.name} ${s.doseText}',
                      ),
                      selected: !notTaken.contains(s.id),
                      onSelected: (on) => setState(
                        () => on ? notTaken.remove(s.id) : notTaken.add(s.id),
                      ),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                TextButton.icon(
                  key: const ValueKey('eveningNote'),
                  onPressed: () async {
                    final n = await askNote(context, note);
                    if (n != null) setState(() => note = n.isEmpty ? null : n);
                  },
                  icon: Icon(
                    note == null ? Icons.note_add_outlined : Icons.note,
                  ),
                  label: Text(note == null ? 'Note' : 'Edit note'),
                ),
                const Spacer(),
                FilledButton(
                  key: const ValueKey('eveningDone'),
                  onPressed: () => _done(target),
                  child: const Text('Done'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _done(int? target) async {
    final repo = ref.read(dailyRepositoryProvider);
    final messenger = ScaffoldMessenger.of(context);
    final date = widget.date;
    await repo.saveEvening(
      date: date,
      protein: protein,
      settings: widget.settings,
      proteinTarget: target,
      notTaken: notTaken,
      notes: note,
    );
    messenger.showSnackBar(
      SnackBar(
        content: const Text('Evening check-in saved'),
        persist: false, // an Undo bar must not stay over buttons
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => repo.deleteEvening(date),
        ),
      ),
    );
  }
}
