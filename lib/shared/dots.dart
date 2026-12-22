import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'theme.dart';

/// A tile of the design (decision #46): flat, one step above black, with a
/// hairline and large corners. Tappable when [onTap] is set.
class Tile extends StatelessWidget {
  const Tile({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.padding = const EdgeInsets.all(16),
    this.height,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final EdgeInsetsGeometry padding;
  final double? height;

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.all(Radius.circular(kTileRadius));
    return Material(
      color: kTile,
      shape: const RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: kLine),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        borderRadius: radius,
        child: SizedBox(
          height: height,
          width: double.infinity,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

/// The small uppercase mono label of a tile ("WEIGHT · KG").
class TileLabel extends StatelessWidget {
  const TileLabel(this.text, {super.key, this.color = kGrey});
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => Text(
    text.toUpperCase(),
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
    style: kLabelStyle.copyWith(color: color),
  );
}

/// What one dot shows.
enum Dot {
  /// Done, or the latest value.
  on,

  /// Partly done, or an earlier value.
  part,

  /// Today or the one in progress: a white ring.
  open,

  /// Planned, not yet due: a dim ring.
  planned,

  /// Empty.
  off,

  /// Needs attention (missed): red.
  alert,
}

/// One dot. Rings for [Dot.open] and [Dot.planned], filled otherwise.
class DotMark extends StatelessWidget {
  const DotMark(this.dot, {super.key, this.size = 10});
  final Dot dot;
  final double size;

  @override
  Widget build(BuildContext context) {
    final (fill, ring) = switch (dot) {
      Dot.on => (kWhite, null),
      Dot.part => (kDotPart, null),
      Dot.open => (null, kWhite),
      Dot.planned => (null, kDim),
      Dot.off => (kDotOff, null),
      Dot.alert => (kRed, null),
    };
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: fill,
        shape: BoxShape.circle,
        border: ring == null
            ? null
            : Border.all(color: ring, width: size < 9 ? 1 : 1.5),
      ),
    );
  }
}

/// A row of dots: progress as dots instead of a bar.
class DotRow extends StatelessWidget {
  const DotRow(this.dots, {super.key, this.size = 10, this.gap = 6});
  final List<Dot> dots;
  final double size;
  final double gap;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (var i = 0; i < dots.length; i++) ...[
        if (i > 0) SizedBox(width: gap),
        DotMark(dots[i], size: size),
      ],
    ],
  );
}

/// A small dot-matrix chart: one column per value, [rows] dots high.
/// With [bars] the column fills from the bottom (steps); otherwise one dot
/// marks the value's level (weight). Null values leave an empty column.
class DotColumns extends StatelessWidget {
  const DotColumns(
    this.values, {
    super.key,
    this.rows = 5,
    this.bars = false,
    this.max,
    this.size = 5,
    this.gap = 3,
  });

  final List<double?> values;
  final int rows;
  final bool bars;

  /// The value of a full column (bars); the range of the values otherwise.
  final double? max;
  final double size;
  final double gap;

  /// Filled rows (bars) or the marked row (levels) per value, from 0 at the
  /// bottom; null for no value.
  static List<int?> levels(
    List<double?> values, {
    required int rows,
    required bool bars,
    double? max,
  }) {
    final known = values.whereType<double>();
    if (known.isEmpty) return [for (final _ in values) null];
    if (bars) {
      final top = max ?? known.reduce(math.max);
      return [
        for (final v in values)
          v == null || top <= 0
              ? null
              : (v / top * rows).round().clamp(0, rows),
      ];
    }
    final lo = known.reduce(math.min), hi = known.reduce(math.max);
    return [
      for (final v in values)
        v == null
            ? null
            : hi == lo
            ? rows ~/ 2
            : ((v - lo) / (hi - lo) * (rows - 1)).round(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final lv = levels(values, rows: rows, bars: bars, max: max);
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (var i = 0; i < values.length; i++) ...[
          if (i > 0) SizedBox(width: gap + 1),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var r = rows - 1; r >= 0; r--) ...[
                DotMark(_dot(lv[i], r, i == values.length - 1), size: size),
                if (r > 0) SizedBox(height: gap),
              ],
            ],
          ),
        ],
      ],
    );
  }

  Dot _dot(int? level, int row, bool latest) {
    if (level == null) return Dot.off;
    final hit = bars ? row < level : row == level;
    if (!hit) return Dot.off;
    return latest ? Dot.on : Dot.part;
  }
}

/// The rest ring (owner, 24 Nov): a red dot goes round once in [lap] like
/// a seconds hand, one dot per [lap] / [count]; the dots it has passed turn
/// white. From [lap] on the whole ring is red.
({int filled, int? hand, bool allRed}) restRingState(
  Duration? rest, {
  int count = 60,
  Duration lap = const Duration(minutes: 2),
}) {
  if (rest == null) return (filled: 0, hand: null, allRed: false);
  if (rest >= lap) return (filled: count, hand: null, allRed: true);
  final i = rest.inMilliseconds * count ~/ lap.inMilliseconds;
  return (filled: i, hand: i, allRed: false);
}

/// A ring of [count] dots, the first [filled] white (clockwise from the
/// top), the [hand] dot red and larger, the dots in [marks] larger and
/// [alert] dots red. The child sits in the middle (the rest timer).
class DotRing extends StatelessWidget {
  const DotRing({
    super.key,
    required this.count,
    required this.filled,
    this.hand,
    this.marks = const {},
    this.alert = const {},
    this.diameter = 140,
    this.child,
  });

  final int count;
  final int filled;
  final int? hand;
  final Set<int> marks;
  final Set<int> alert;
  final double diameter;
  final Widget? child;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: diameter,
    child: CustomPaint(
      painter: _RingPainter(count, filled, hand, marks, alert),
      child: Center(child: child),
    ),
  );
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.count, this.filled, this.hand, this.marks, this.alert);
  final int count;
  final int filled;
  final int? hand;
  final Set<int> marks;
  final Set<int> alert;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2 - 5;
    // Smaller dots when there are many, so neighbours don't touch.
    final dot = count > 40 ? 1.8 : 2.5;
    final paint = Paint()..isAntiAlias = true;
    for (var i = 0; i < count; i++) {
      final a = i / count * 2 * math.pi;
      final p = c + Offset(r * math.sin(a), -r * math.cos(a));
      paint.color = alert.contains(i) || i == hand
          ? kRed
          : i < filled
          ? kWhite
          : marks.contains(i)
          ? kGrey
          : kDotOff;
      canvas.drawCircle(
        p,
        i == hand
            ? dot + 1.6
            : marks.contains(i)
            ? dot + 1.5
            : dot,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.count != count ||
      old.filled != filled ||
      old.hand != hand ||
      old.marks != marks ||
      old.alert != alert;
}
