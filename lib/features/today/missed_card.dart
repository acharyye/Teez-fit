import 'package:engine/engine.dart' show TrainingDay;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../shared/widgets.dart';
import '../train/plan.dart';
import 'evening_card.dart' show askNote;

/// Reasons for a missed session (spec 02 §5.3).
const missedReasons = {
  'tired': 'Tired',
  'no_time_work': 'No time (work)',
  'travel': 'Travel',
  'injury_pain': 'Injury / pain',
  'illness': 'Illness',
  'social_event': 'Social event',
  'low_motivation': 'Low motivation',
  'gym_closed_crowded': 'Gym closed / crowded',
  'planned_rest': 'Planned rest',
  'other': 'Other',
};

/// A training day with no session (spec 04 §4.1): reason chips, then Save.
/// Worded neutrally, with no streaks (spec 04 §2: no guilt UI).
class MissedCard extends ConsumerStatefulWidget {
  const MissedCard({
    super.key,
    required this.date,
    required this.day,
    required this.isToday,
  });

  final String date;
  final TrainingDay day;
  final bool isToday;

  @override
  ConsumerState<MissedCard> createState() => _MissedCardState();
}

class _MissedCardState extends ConsumerState<MissedCard> {
  String? reason;
  String? note;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final name = dayNames[widget.day];
    return Card(
      key: ValueKey('missedCard-${widget.date}'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.isToday
                  ? 'No $name session today'
                  : 'Yesterday: no $name session logged',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            ChoiceRow<String>(
              label: 'What got in the way?',
              keyPrefix: 'missed',
              expand: false,
              options: missedReasons,
              selected: reason,
              onSelected: (v) => setState(() => reason = v),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                TextButton.icon(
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
                  key: ValueKey('missedSave-${widget.date}'),
                  onPressed: reason == null ? null : _save,
                  child: const Text('Save'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _save() async {
    final repo = ref.read(dailyRepositoryProvider);
    final messenger = ScaffoldMessenger.of(context);
    final date = widget.date;
    await repo.recordMissed(
      date: date,
      plannedDay: widget.day.name,
      reason: reason,
      note: note,
    );
    messenger.showSnackBar(
      SnackBar(
        content: const Text('Noted'),
        persist: false, // an Undo bar must not stay over buttons
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => repo.deleteMissed(date),
        ),
      ),
    );
  }
}
