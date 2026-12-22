import 'dart:math' as math;

import 'package:engine/engine.dart' show Day;
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import 'format.dart';
import 'theme.dart';

/// Daily values as dots plus a trend line (gaps where the trend is
/// undefined), between the days [from] and [to]. Used for bodyweight with
/// its 7-day mean, body composition and e1RM with Ê (spec 04 §4.4).
class TrendChart extends StatelessWidget {
  const TrendChart({
    super.key,
    required this.dots,
    required this.line,
    required this.from,
    required this.to,
    required this.format,
    this.empty = 'No data in this range yet',
  });

  final Map<Day, double> dots;
  final List<({Day day, double? v})> line;
  final Day from;
  final Day to;

  /// Value label for the y axis and the touch tooltip, e.g. "64.5 kg".
  final String Function(double) format;
  final String empty;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    bool inRange(Day d) => d >= from && d <= to;
    final dotSpots = [
      for (final e
          in dots.entries.where((e) => inRange(e.key)).toList()
            ..sort((a, b) => a.key.compareTo(b.key)))
        FlSpot(e.key.toDouble(), e.value),
    ];
    final lineSpots = [
      for (final p in line)
        if (inRange(p.day))
          p.v == null ? FlSpot.nullSpot : FlSpot(p.day.toDouble(), p.v!),
    ];
    final values = [
      for (final s in [...dotSpots, ...lineSpots])
        if (s != FlSpot.nullSpot) s.y,
    ];
    if (values.isEmpty) {
      return SizedBox(
        height: kChartHeight / 2,
        child: Center(
          child: Text(
            empty,
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
      );
    }
    var lo = values.reduce(math.min), hi = values.reduce(math.max);
    final pad = math.max((hi - lo) * 0.1, 0.5);
    lo -= pad;
    hi += pad;
    final span = math.max(to - from, 1).toDouble();
    final labelStyle = theme.textTheme.labelSmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );

    return SizedBox(
      height: kChartHeight,
      child: LineChart(
        LineChartData(
          minX: from.toDouble(),
          maxX: to.toDouble(),
          minY: lo,
          maxY: hi,
          clipData: const FlClipData.all(),
          borderData: FlBorderData(show: false),
          gridData: FlGridData(
            drawVerticalLine: false,
            getDrawingHorizontalLine: (_) =>
                FlLine(color: scheme.outlineVariant, strokeWidth: 1),
          ),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 44,
                getTitlesWidget: (v, meta) => v == meta.min || v == meta.max
                    ? const SizedBox.shrink()
                    : SideTitleWidget(
                        meta: meta,
                        child: Text(meta.formattedValue, style: labelStyle),
                      ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                // Weekly labels for 4 weeks, 4-weekly for 3 months.
                interval: span <= 35
                    ? 7
                    : span <= 100
                    ? 28
                    : math.max((span / 4).roundToDouble(), 1),
                // fl_chart adds labels at both ends too, which collide with
                // the interval labels; leave those out.
                getTitlesWidget: (v, meta) => v == meta.min || v == meta.max
                    ? const SizedBox.shrink()
                    : SideTitleWidget(
                        meta: meta,
                        child: Text(shortDay(v.round()), style: labelStyle),
                      ),
              ),
            ),
          ),
          lineTouchData: LineTouchData(
            touchTooltipData: LineTouchTooltipData(
              getTooltipColor: (_) => scheme.surfaceContainerHighest,
              getTooltipItems: (spots) => [
                for (final s in spots)
                  s.barIndex == 0
                      ? LineTooltipItem(
                          '${format(s.y)}\n${shortDay(s.x.round())}',
                          theme.textTheme.labelMedium!.copyWith(
                            color: scheme.onSurface,
                          ),
                        )
                      : null,
              ],
            ),
          ),
          lineBarsData: [
            // Daily values: dots only.
            LineChartBarData(
              spots: dotSpots,
              barWidth: 0,
              color: Colors.transparent,
              dotData: FlDotData(
                getDotPainter: (_, _, _, _) => FlDotCirclePainter(
                  radius: kChartDot,
                  color: scheme.secondary,
                  strokeWidth: 0,
                ),
              ),
            ),
            // Trend line.
            LineChartBarData(
              spots: lineSpots,
              barWidth: kChartLine,
              color: scheme.onSurface,
              dotData: const FlDotData(show: false),
            ),
          ],
        ),
        duration: Duration.zero,
      ),
    );
  }
}
