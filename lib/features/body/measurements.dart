import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/database.dart';
import '../../shared/format.dart';
import '../../shared/dots.dart';
import '../../shared/theme.dart';
import '../../shared/widgets.dart';

/// The four tape sites (spec 02 §6).
enum Site {
  waist('Waist', 'at the navel'),
  chest('Chest', ''),
  arm('Arm', 'right upper arm, flexed'),
  thigh('Thigh', 'right mid-thigh');

  const Site(this.label, this.how);
  final String label;
  final String how;

  double? of(Measurement m) => switch (this) {
    Site.waist => m.waistCm,
    Site.chest => m.chestCm,
    Site.arm => m.armCm,
    Site.thigh => m.thighCm,
  };
}

String cm(double v) => '${v.toStringAsFixed(1)} cm';

/// The last value of [site] and its date, from rows newest first.
(double, Measurement)? lastOf(Site site, List<Measurement> rows) {
  for (final m in rows) {
    final v = site.of(m);
    if (v != null) return (v, m);
  }
  return null;
}

/// Tape measurements, every 2 weeks (spec 04 §4.4): ±0.5 cm steppers
/// pre-filled with the previous values, which stay visible. Save confirms
/// them. A site never measured before starts empty and is typed once.
class MeasurementsScreen extends ConsumerStatefulWidget {
  const MeasurementsScreen({super.key});

  @override
  ConsumerState<MeasurementsScreen> createState() => _MeasurementsScreenState();
}

class _MeasurementsScreenState extends ConsumerState<MeasurementsScreen> {
  final values = <Site, double>{};
  bool loaded = false;

  @override
  Widget build(BuildContext context) {
    final rows = ref.watch(measurementsProvider).value;
    final theme = Theme.of(context);
    if (rows != null && !loaded) {
      loaded = true;
      for (final s in Site.values) {
        final l = lastOf(s, rows);
        if (l != null) values[s] = l.$1;
      }
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Measurements')),
      body: rows == null
          ? const SizedBox.shrink()
          : SingleChildScrollView(
              padding: screenPadding(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tape, Sunday morning before eating.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  for (final s in Site.values) ...[
                    const SizedBox(height: kGapL),
                    _SiteRow(
                      site: s,
                      value: values[s],
                      last: lastOf(s, rows),
                      onChanged: (v) => setState(() => values[s] = v),
                    ),
                  ],
                  const SizedBox(height: kGapL),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      key: const ValueKey('measureSave'),
                      onPressed: values.isEmpty ? null : _save,
                      child: const Text('Save'),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Future<void> _save() async {
    await ref
        .read(periodicRepositoryProvider)
        .saveMeasurement(
          waist: values[Site.waist],
          chest: values[Site.chest],
          arm: values[Site.arm],
          thigh: values[Site.thigh],
        );
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Measurements saved')));
    Navigator.pop(context);
  }
}

class _SiteRow extends StatelessWidget {
  const _SiteRow({
    required this.site,
    required this.value,
    required this.last,
    required this.onChanged,
  });

  final Site site;
  final double? value;
  final (double, Measurement)? last;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final helper = [
      if (site.how.isNotEmpty) site.how,
      if (last != null)
        'last ${cm(last!.$1)} (${shortDate(last!.$2.measuredAt.toLocal())})',
    ].join(' · ');
    return Column(
      key: ValueKey('site-${site.name}'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(site.label, style: theme.textTheme.titleMedium),
        if (helper.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              helper,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        const SizedBox(height: kGapM),
        if (value == null)
          OutlinedButton.icon(
            key: ValueKey('${site.name}-enter'),
            onPressed: () async {
              final v = await _typeValue(context, site.label);
              if (v != null) onChanged(v);
            },
            icon: const Icon(Icons.keyboard),
            label: const Text('Enter'),
          )
        else
          NumberStepper(
            keyPrefix: site.name,
            value: value!,
            step: 0.5,
            min: 10,
            max: 200,
            format: (v) => cm(v.toDouble()),
            onChanged: (v) => onChanged(v.toDouble()),
          ),
      ],
    );
  }
}

/// A one-time typed value (10–200 cm) for a site never measured before.
Future<double?> _typeValue(BuildContext context, String label) {
  final c = TextEditingController();
  double? parse() {
    final v = double.tryParse(c.text.replaceAll(',', '.'));
    return v != null && v >= 10 && v <= 200 ? (v * 2).round() / 2 : null;
  }

  return showDialog<double>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(label),
      content: TextField(
        key: const ValueKey('typedValue'),
        controller: c,
        autofocus: true,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
        ],
        decoration: const InputDecoration(suffixText: 'cm'),
        onSubmitted: (_) => Navigator.pop(ctx, parse()),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const ValueKey('typedOk'),
          onPressed: () => Navigator.pop(ctx, parse()),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}

/// Body section: the latest measurements with the change since the
/// previous ones, and the entry button.
class MeasurementsSection extends ConsumerWidget {
  const MeasurementsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final rows = ref.watch(measurementsProvider).value ?? const <Measurement>[];
    final latest = rows.firstOrNull;
    final previous = rows.length > 1 ? rows[1] : null;
    String change(Site s) {
      final a = latest == null ? null : s.of(latest);
      final b = previous == null ? null : s.of(previous);
      if (a == null || b == null) return '';
      final d = a - b;
      return d == 0
          ? ' (±0)'
          : ' (${d > 0 ? '+' : '−'}${d.abs().toStringAsFixed(1)})';
    }

    return Column(
      key: const ValueKey('measurementsSection'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const TileLabel('Measurements'),
        const SizedBox(height: kGapS),
        if (latest == null)
          Text(
            'None yet. Every 2 weeks: waist, chest, arm, thigh.',
            style: theme.textTheme.bodySmall,
          )
        else ...[
          Text(
            shortDate(latest.measuredAt.toLocal()),
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          for (final s in Site.values)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                children: [
                  Expanded(child: Text(s.label)),
                  Text(
                    s.of(latest) == null
                        ? '–'
                        : '${cm(s.of(latest)!)}${change(s)}',
                    key: ValueKey('ms-${s.name}'),
                  ),
                ],
              ),
            ),
        ],
        const SizedBox(height: kGapM),
        OutlinedButton(
          key: const ValueKey('openMeasurements'),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute<void>(builder: (_) => const MeasurementsScreen()),
          ),
          child: const Text('Enter measurements'),
        ),
      ],
    );
  }
}
