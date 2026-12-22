import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/backup.dart';
import '../../data/database.dart';
import '../../data/dry_run.dart';
import '../../shared/theme.dart';
import '../body/photos.dart' show photoDirProvider;

/// The gym a new workout starts with. Saved while typing (no Save button)
/// and again when the screen closes, so nothing typed is lost.
class DefaultGymField extends ConsumerStatefulWidget {
  const DefaultGymField({super.key});

  @override
  ConsumerState<DefaultGymField> createState() => _DefaultGymFieldState();
}

class _DefaultGymFieldState extends ConsumerState<DefaultGymField> {
  late final AppDatabase _db;
  late final TextEditingController _text;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    // Kept in fields: [dispose] saves, and may not use ref.
    _db = ref.read(databaseProvider);
    _text = TextEditingController(
      text: ref.read(settingsProvider).value?.defaultGym ?? '',
    );
  }

  Future<void> _save() async {
    _debounce?.cancel();
    final v = _text.text.trim();
    final s = await _db.loadSettings();
    if (s.defaultGym != v) await _db.saveSettings(s.copyWith(defaultGym: v));
  }

  @override
  void dispose() {
    unawaited(_save());
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TextField(
    key: const ValueKey('defaultGym'),
    controller: _text,
    textCapitalization: TextCapitalization.words,
    decoration: const InputDecoration(
      labelText: 'Default gym',
      helperText: 'Filled in when you start a workout. Saved automatically.',
      helperMaxLines: 2,
    ),
    onChanged: (_) {
      _debounce?.cancel();
      _debounce = Timer(const Duration(milliseconds: 600), _save);
    },
    onSubmitted: (_) => _save(),
    onTapOutside: (_) => FocusScope.of(context).unfocus(),
  );
}

/// "Delete dry-run data" (spec 02 §2): shown while the dry run left logs.
class DryRunSection extends ConsumerStatefulWidget {
  const DryRunSection({super.key});

  @override
  ConsumerState<DryRunSection> createState() => _DryRunSectionState();
}

class _DryRunSectionState extends ConsumerState<DryRunSection> {
  late Future<DryRunCounts> _counts = countDryRun(ref.read(databaseProvider));

  Future<void> _confirm(DryRunCounts c) async {
    final start = ref.read(settingsProvider).value?.phases.calibrationStart;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete dry-run data?'),
        content: Text(
          'Deletes everything recorded before the experiment starts '
          '($start): ${c.summary}.'
          '${c.photos > 0 ? ' The photo files are deleted too.' : ''}\n\n'
          'Kept: the program and settings. Loads used in the dry run '
          'become the starting loads. Health Connect keeps its own copy; '
          'the app won’t read anything before $start again.\n\n'
          'This can’t be undone. Export first if you want a copy.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            key: const ValueKey('dryRunConfirm'),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    final done = await deleteDryRunData(
      ref.read(databaseProvider),
      photoDir: c.photos > 0 ? await ref.read(photoDirProvider.future) : null,
    );
    messenger.showSnackBar(SnackBar(content: Text('Deleted ${done.summary}.')));
    final counts = countDryRun(ref.read(databaseProvider));
    setState(() {
      _counts = counts;
    });
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<DryRunCounts>(
    future: _counts,
    builder: (context, snap) {
      final c = snap.data;
      if (c == null || c.total == 0) return const SizedBox.shrink();
      final theme = Theme.of(context);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Dry run', style: theme.textTheme.titleMedium),
          const SizedBox(height: kGapS),
          Text(
            'Before the experiment starts, delete the test data: '
            '${c.summary}.',
            key: const ValueKey('dryRunSummary'),
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: kGapM),
          OutlinedButton.icon(
            key: const ValueKey('dryRunDelete'),
            style: OutlinedButton.styleFrom(
              foregroundColor: theme.colorScheme.error,
              side: BorderSide(color: theme.colorScheme.error),
            ),
            onPressed: () => _confirm(c),
            icon: const Icon(Icons.delete_outline),
            label: const Text('Delete dry-run data'),
          ),
        ],
      );
    },
  );
}

/// Weekly auto-backup (spec 04 §7, decision #36): the folder, the last
/// backup and a manual run. Photos are never included.
class BackupSection extends ConsumerWidget {
  const BackupSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = ref.watch(backupStateProvider).value ?? const BackupState();
    final repo = ref.read(backupRepositoryProvider);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    Future<void> run(Future<Object?> Function() f, String done) async {
      final r = await f();
      if (!context.mounted || r == null || r == false) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(done)));
    }

    return Column(
      key: const ValueKey('backupSection'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Weekly backup', style: theme.textTheme.titleMedium),
        const SizedBox(height: kGapS),
        Text(
          s.folderUri == null
              ? 'Choose a folder: every 7 days the app writes the CSV zip '
                    'there when it opens. Photos stay on the phone.'
              : 'Folder: ${s.folderName}',
          key: const ValueKey('backupFolder'),
        ),
        if (s.lastAt != null)
          Text(
            'Last backup: ${backupWhen(s.lastAt!)}',
            key: const ValueKey('backupLast'),
            style: muted,
          ),
        if (s.lastError != null)
          Text(
            'Last try failed: ${s.lastError}',
            key: const ValueKey('backupError'),
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.error,
            ),
          ),
        const SizedBox(height: kGapM),
        Wrap(
          spacing: kGapS,
          runSpacing: kGapS,
          children: [
            OutlinedButton(
              key: const ValueKey('backupChoose'),
              onPressed: () => run(repo.chooseFolder, 'Folder saved'),
              child: Text(
                s.folderUri == null ? 'Choose folder' : 'Change folder',
              ),
            ),
            if (s.folderUri != null)
              OutlinedButton(
                key: const ValueKey('backupNow'),
                onPressed: () =>
                    run(() => repo.backUp(force: true), 'Backup written'),
                child: const Text('Back up now'),
              ),
          ],
        ),
      ],
    );
  }
}
