import 'dart:io';

import 'package:engine/engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../app/providers.dart';
import '../../data/export.dart';
import '../../shared/dots.dart';
import '../../shared/theme.dart';
import '../../shared/widgets.dart';
import 'data_section.dart';
import 'daily_settings.dart';
import 'health_screen.dart';
import 'plan_screen.dart';

/// App bar with the Settings icon (spec 04 §3: Settings sit top right),
/// and an optional small label above the title ("TUE 24 NOV").
AppBar settingsAppBar(BuildContext context, String title, {String? label}) =>
    AppBar(
      toolbarHeight: label == null ? null : 76,
      title: label == null
          ? Text(title)
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TileLabel(label),
                const SizedBox(height: 2),
                Text(title),
              ],
            ),
      actions: [
        IconButton(
          key: const ValueKey('settings'),
          icon: const Icon(Icons.settings),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
          ),
        ),
      ],
    );

/// Settings (spec 04 §4.6).
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider).value;
    if (s == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final db = ref.read(databaseProvider);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: screenPadding(context),
        children: [
          ListTile(
            key: const ValueKey('weeklyPlan'),
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.calendar_month_outlined),
            title: const Text('Weekly plan'),
            subtitle: Text(
              s.rotatesOn(ref.read(clockProvider)())
                  ? 'Next workout and training days'
                  : 'Week 1: the day for each workout',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => const WeeklyPlanScreen()),
            ),
          ),
          const SizedBox(height: kGapM),
          Text('Mode', style: theme.textTheme.titleMedium),
          const SizedBox(height: kGapM),
          SegmentedButton<Mode>(
            segments: const [
              ButtonSegment(value: Mode.normal, label: Text('Normal')),
              ButtonSegment(value: Mode.hardcore, label: Text('Hardcore')),
            ],
            selected: {s.mode},
            onSelectionChanged: (v) =>
                db.saveSettings(s.copyWith(mode: v.first)),
          ),
          const SizedBox(height: kGapS),
          Text(
            s.mode == Mode.normal
                ? 'Targets follow your learned rate. Recommended.'
                : 'Higher targets, stop closer to failure, more missed sets.',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: kGapL),
          Text('Load increase trigger', style: theme.textTheme.titleMedium),
          const SizedBox(height: kGapM),
          SegmentedButton<IncreaseTrigger>(
            segments: const [
              ButtonSegment(
                value: IncreaseTrigger.totalReps,
                label: Text('Total reps ≥ 10n'),
              ),
              ButtonSegment(
                value: IncreaseTrigger.everySet,
                label: Text('Every set ≥ 10'),
              ),
            ],
            selected: {s.trigger},
            onSelectionChanged: (v) =>
                db.saveSettings(s.copyWith(trigger: v.first)),
          ),
          const SizedBox(height: kGapL),
          Text('Protein factor', style: theme.textTheme.titleMedium),
          const SizedBox(height: kGapM),
          Row(
            children: [
              NumberStepper(
                keyPrefix: 'proteinFactor',
                value: s.proteinFactor,
                step: 0.1,
                min: 1.6,
                max: 2.2,
                format: (v) => '${v.toStringAsFixed(1)} g/kg',
                onChanged: (v) => db.saveSettings(
                  s.copyWith(proteinFactor: double.parse(v.toStringAsFixed(1))),
                ),
              ),
            ],
          ),
          const SizedBox(height: kGapS),
          Text(
            'Daily target = factor × 7-day bodyweight, rounded to 5 g.',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: kGapL),
          const RemindersSection(),
          const SizedBox(height: kGapL),
          const SupplementsSection(),
          const SizedBox(height: kGapL),
          Text('Data', style: theme.textTheme.titleMedium),
          ListTile(
            key: const ValueKey('healthConnect'),
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.favorite_outline),
            title: const Text('Health Connect and Renpho import'),
            subtitle: Text(switch (ref.watch(healthAccessProvider).value) {
              null => '…',
              final a when a.connected => 'Connected',
              _ => 'Not connected',
            }),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => const HealthScreen()),
            ),
          ),
          const SizedBox(height: kGapM),
          const DefaultGymField(),
          const SizedBox(height: kGapL),
          Text('Experiment', style: theme.textTheme.titleMedium),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Phases'),
            subtitle: Text(
              'Calibration from ${s.phases.calibrationStart}, '
              'analysis from ${s.phases.analysisStart}',
            ),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Algorithm version'),
            subtitle: Text(s.engineConfig.version),
          ),
          const SizedBox(height: kGapM),
          FilledButton.icon(
            key: const ValueKey('export'),
            onPressed: () => _export(context, ref),
            icon: const Icon(Icons.ios_share),
            label: const Text('Export data (CSV zip)'),
          ),
          const SizedBox(height: kGapL),
          const BackupSection(),
          const SizedBox(height: kGapL),
          const DryRunSection(),
        ],
      ),
    );
  }

  Future<void> _export(BuildContext context, WidgetRef ref) async {
    final db = ref.read(databaseProvider);
    final bytes = await exportBundle(db);
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/${exportFileName(DateTime.now())}');
    await file.writeAsBytes(bytes, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/zip')],
        subject: 'Gym app export',
      ),
    );
  }
}
