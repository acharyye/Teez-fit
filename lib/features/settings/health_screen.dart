import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../health/health_connect.dart';
import '../../health/renpho_csv.dart';
import '../../health/source.dart';
import '../../health/summary.dart';
import '../../shared/theme.dart';

/// Shows "Write test data" (emulator only; needs a profile build whose
/// manifest has the write permissions).
const _hcTest = bool.fromEnvironment('HC_TEST');

/// Why each Health Connect type is read (spec 04 §6 onboarding).
const healthTypeReasons = [
  (
    HealthType.weight,
    'Weight (Renpho)',
    'The 7-day average sets chin-up loads and the protein target.',
  ),
  (
    HealthType.bodyFat,
    'Body fat (Renpho)',
    'Body composition trend; only 7-day averages are used.',
  ),
  (
    HealthType.leanMass,
    'Lean body mass (Renpho)',
    'Muscle gain is one of the experiment’s outcomes.',
  ),
  (
    HealthType.sleepSession,
    'Sleep and sleep stages (Fitbit)',
    'Sleep the night before each session; shown in the morning check-in.',
  ),
  (
    HealthType.restingHr,
    'Resting heart rate (Fitbit)',
    'Recovery: its deviation from your 7-day baseline.',
  ),
  (
    HealthType.hrv,
    'Heart rate variability (Fitbit)',
    'Recovery: nightly HRV against your 7-day baseline.',
  ),
  (
    HealthType.heartRate,
    'Heart rate (Fitbit)',
    'Only during workouts plus 30 minutes, as a relative training load.',
  ),
  (HealthType.steps, 'Steps (Fitbit)', 'Daily activity outside the gym.'),
];

String _ago(DateTime t, DateTime now) {
  final d = now.difference(t);
  if (d.inMinutes < 1) return 'just now';
  if (d.inMinutes < 60) return '${d.inMinutes} min ago';
  if (d.inHours < 48) return '${d.inHours} h ago';
  return '${d.inDays} days ago';
}

String _when(DateTime t) =>
    '${t.day}.${t.month}. ${t.hour.toString().padLeft(2, '0')}:'
    '${t.minute.toString().padLeft(2, '0')}';

/// Asks for the Health Connect permissions, then syncs.
Future<void> connectHealth(BuildContext context, WidgetRef ref) async {
  final a = await ref.read(healthSourceProvider).requestAccess();
  ref.invalidate(healthAccessProvider);
  if (a.connected) {
    await ref.read(healthSyncRunnerProvider).run(force: true);
  }
}

/// Picks a Renpho CSV export and imports it (spec 02 §9).
Future<void> importRenphoFlow(BuildContext context, WidgetRef ref) async {
  final messenger = ScaffoldMessenger.of(context);
  String? text;
  try {
    text = await ref.read(platformProvider).pickTextFile();
  } catch (e) {
    messenger.showSnackBar(SnackBar(content: Text('Could not read file: $e')));
    return;
  }
  if (text == null) return;
  final parsed = parseRenphoCsv(text);
  if (parsed.rows.isEmpty) {
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          'No measurements found. Is this the Renpho CSV export? '
          'Columns: ${parsed.columns.keys.take(6).join(', ')}',
        ),
      ),
    );
    return;
  }
  final r = await importRenpho(
    ref.read(databaseProvider),
    parsed,
    clock: ref.read(clockProvider),
  );
  messenger.showSnackBar(
    SnackBar(content: Text('Renpho import: ${r.summary}')),
  );
}

/// Health Connect: permissions with their reasons, sync status, data
/// sources, Renpho CSV import (spec 04 §4.6, §6).
class HealthScreen extends ConsumerStatefulWidget {
  const HealthScreen({super.key});

  @override
  ConsumerState<HealthScreen> createState() => _HealthScreenState();
}

class _HealthScreenState extends ConsumerState<HealthScreen> {
  bool _syncing = false;

  Future<void> _syncNow({bool full = false}) async {
    setState(() => _syncing = true);
    try {
      await ref.read(healthSyncRunnerProvider).run(force: true, full: full);
    } finally {
      if (mounted) setState(() => _syncing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final access = ref.watch(healthAccessProvider);
    final a = access.value;
    final last = ref.watch(lastSyncProvider).value;
    final seen = ref.watch(healthSeenProvider).value ?? const <OriginSeen>[];
    final lastImport = ref.watch(lastRenphoImportProvider).value;
    final now = ref.read(clockProvider)();

    final status = switch (a?.availability) {
      null => 'Checking…',
      HealthAvailability.unavailable =>
        'Health Connect isn’t available on this phone. Weight can still be '
            'entered by hand in Body.',
      HealthAvailability.needsUpdate =>
        'Health Connect needs an update from the Play Store.',
      HealthAvailability.available when !a!.connected =>
        'Not connected. The app works without it (weight by hand), but '
            'sleep, HRV, resting HR and steps only come from Health Connect.',
      _ =>
        'Connected. ${a!.background ? 'Syncs on open and about every 3 hours.' : 'Syncs when the app opens (background reads not allowed).'}',
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Health Connect')),
      body: ListView(
        padding: screenPadding(context),
        children: [
          Text(status, key: const ValueKey('hcStatus')),
          const SizedBox(height: kGapM),
          if (a?.availability == HealthAvailability.available)
            FilledButton.icon(
              key: const ValueKey('hcConnect'),
              onPressed: () => connectHealth(context, ref),
              icon: const Icon(Icons.favorite_outline),
              label: Text(
                a!.connected && a.granted.length < HealthType.permissions.length
                    ? 'Allow the remaining types'
                    : a.connected && !a.background
                    ? 'Allow background reads'
                    : a.connected
                    ? 'Review permissions'
                    : 'Connect Health Connect',
              ),
            ),
          const SizedBox(height: kGapL),
          Text('What is read, and why', style: theme.textTheme.titleMedium),
          const SizedBox(height: kGapS),
          Text(
            'Read only. Nothing is written to Health Connect or sent anywhere.',
            style: theme.textTheme.bodySmall,
          ),
          for (final (type, title, why) in healthTypeReasons)
            ListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              leading: Icon(
                a?.granted.contains(type) ?? false
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked,
                color: a?.granted.contains(type) ?? false
                    ? theme.colorScheme.primary
                    : null,
              ),
              title: Text(title),
              subtitle: Text(why),
            ),
          const Divider(height: kGapL * 2),
          Text('Sync', style: theme.textTheme.titleMedium),
          const SizedBox(height: kGapS),
          Text(
            last == null
                ? 'Not synced yet.'
                : 'Last sync ${_ago(last.at, now)}: ${last.records} records'
                      '${last.ok ? '' : '\nProblem: ${last.error}'}',
            key: const ValueKey('hcLastSync'),
          ),
          const SizedBox(height: kGapM),
          OutlinedButton.icon(
            key: const ValueKey('hcSyncNow'),
            onPressed: (a?.connected ?? false) && !_syncing ? _syncNow : null,
            icon: _syncing
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sync),
            label: const Text('Sync now'),
          ),
          TextButton(
            key: const ValueKey('hcFullSync'),
            onPressed: (a?.connected ?? false) && !_syncing
                ? () => _syncNow(full: true)
                : null,
            child: const Text('Re-read the last 30 days'),
          ),
          const SizedBox(height: kGapS),
          Text(
            'Each sync re-reads the last 7 days, so data the Fitbit or Renpho '
            'app uploads late still arrives. Use this if an app was offline '
            'for longer.',
            style: theme.textTheme.bodySmall,
          ),
          if (seen.isNotEmpty) ...[
            const SizedBox(height: kGapL),
            Text('Data sources', style: theme.textTheme.titleSmall),
            for (final MapEntry(key: origin, value: list) in _byOrigin(
              seen,
            ).entries)
              ListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                title: Text(origin),
                subtitle: Text(
                  '${list.map((s) => _typeLabel(s.type)).toSet().join(', ')}'
                  ' · latest ${_when(list.map((s) => s.last).reduce((x, y) => x.isAfter(y) ? x : y))}',
                ),
              ),
          ],
          const Divider(height: kGapL * 2),
          Text('Renpho CSV', style: theme.textTheme.titleMedium),
          const SizedBox(height: kGapS),
          Text(
            'Monthly: export the CSV in the Renpho app, save it, then import '
            'it here for muscle mass, body water, BMR and the other extras. '
            'Importing a file twice changes nothing.',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: kGapS),
          Text(
            lastImport == null
                ? 'Never imported.'
                : 'Last import ${_ago(lastImport, now)}.',
          ),
          const SizedBox(height: kGapM),
          OutlinedButton.icon(
            key: const ValueKey('renphoImport'),
            onPressed: () => importRenphoFlow(context, ref),
            icon: const Icon(Icons.upload_file),
            label: const Text('Import Renpho CSV'),
          ),
          if (_hcTest || kDebugMode) ...[
            const Divider(height: kGapL * 2),
            OutlinedButton(
              key: const ValueKey('hcTestData'),
              onPressed: () async {
                final src = ref.read(healthSourceProvider);
                if (src is! HealthConnectSource) return;
                final n = await src.writeTestData(DateTime.now());
                ref.invalidate(healthAccessProvider);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Wrote $n test records')),
                  );
                }
              },
              child: const Text('Write test data (emulator)'),
            ),
          ],
        ],
      ),
    );
  }

  static Map<String, List<OriginSeen>> _byOrigin(List<OriginSeen> seen) {
    final m = <String, List<OriginSeen>>{};
    for (final s in seen) {
      (m[s.origin] ??= []).add(s);
    }
    return m;
  }

  static String _typeLabel(String type) => switch (type) {
    HealthType.weight => 'weight',
    HealthType.bodyFat => 'body fat',
    HealthType.leanMass => 'lean mass',
    HealthType.restingHr => 'resting HR',
    HealthType.hrv => 'HRV',
    HealthType.heartRate => 'heart rate',
    HealthType.steps => 'steps',
    _ when type.startsWith('SLEEP') => 'sleep',
    _ => type.toLowerCase(),
  };
}
