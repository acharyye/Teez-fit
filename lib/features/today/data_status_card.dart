import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../health/source.dart';
import '../../health/summary.dart';
import '../settings/health_screen.dart';

/// Data status (spec 04 §4.1, 02 §8): shown only when something needs
/// attention — Health Connect not connected, no Fitbit data for over 24 h,
/// no Renpho weight for over 48 h, Renpho CSV import due. Gaps are only
/// reported for a source that has delivered data before.
class DataStatusCard extends ConsumerWidget {
  const DataStatusCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access = ref.watch(healthAccessProvider).value;
    final seen = ref.watch(healthSeenProvider).value;
    final lastImport = ref.watch(lastRenphoImportProvider);
    if (access == null || seen == null || !lastImport.hasValue) {
      return const SizedBox.shrink();
    }
    final now = ref.read(clockProvider)();
    final gaps = dataGaps(seen, now);
    final importDue = renphoImportDue(
      lastImport: lastImport.value,
      firstScaleRecord: firstScaleRecord(seen),
      now: now,
    );
    final notConnected =
        access.availability == HealthAvailability.available &&
        !access.connected;
    if (!notConnected && !gaps.any && !importDue) {
      return const SizedBox.shrink();
    }

    String? latestOrigin(bool Function(String) f) {
      final m = seen.where((s) => f(s.origin)).toList()
        ..sort((a, b) => b.last.compareTo(a.last));
      return m.firstOrNull?.origin;
    }

    Future<void> open(String? origin) async {
      final ok =
          origin != null && await ref.read(platformProvider).openApp(origin);
      if (!ok && context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Could not open the app')));
      }
    }

    final theme = Theme.of(context);
    Widget item(String key, String text, List<Widget> actions) => Padding(
      key: ValueKey(key),
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(text),
          Wrap(spacing: 8, children: actions),
        ],
      ),
    );

    return Card(
      key: const ValueKey('dataStatusCard'),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Data status', style: theme.textTheme.titleMedium),
            if (notConnected)
              item(
                'statusConnect',
                'Health Connect isn’t connected: weight, sleep, HRV, resting '
                    'HR and steps won’t arrive.',
                [
                  TextButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (_) => const HealthScreen(),
                      ),
                    ),
                    child: const Text('Connect'),
                  ),
                ],
              ),
            if (gaps.wearableSince case final t?)
              item(
                'statusFitbit',
                'No Fitbit data for ${now.difference(t).inHours} h.',
                [
                  TextButton(
                    onPressed: () => open(latestOrigin(isWearableOrigin)),
                    child: const Text('Open Fitbit'),
                  ),
                  TextButton(
                    onPressed: () =>
                        ref.read(healthSyncRunnerProvider).run(force: true),
                    child: const Text('Sync now'),
                  ),
                ],
              ),
            if (gaps.scaleSince case final t?)
              item(
                'statusRenpho',
                'No Renpho weight for ${now.difference(t).inDays} days.',
                [
                  TextButton(
                    onPressed: () => open(latestOrigin(isScaleOrigin)),
                    child: const Text('Open Renpho'),
                  ),
                ],
              ),
            if (importDue)
              item('statusImport', 'Renpho CSV import due (monthly).', [
                TextButton(
                  onPressed: () => importRenphoFlow(context, ref),
                  child: const Text('Import'),
                ),
              ]),
          ],
        ),
      ),
    );
  }
}
