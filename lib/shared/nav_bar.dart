import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';

import 'theme.dart';

/// A spring that settles quickly with a small overshoot: the "liquid" feel
/// of iOS (owner, 18 Nov).
const liquidSpring = SpringDescription(mass: 1, stiffness: 420, damping: 30);

class GymNavItem {
  const GymNavItem({
    this.key,
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });

  final Key? key;
  final IconData icon;
  final IconData selectedIcon;
  final String label;
}

/// Bottom bar (decision #46): icons with uppercase mono labels and one red
/// dot under the selected tab, the design's decorative red. The dot moves to
/// a newly selected tab on a spring and stretches while it moves, like a
/// drop of liquid.
class GymNavBar extends StatefulWidget {
  const GymNavBar({
    super.key,
    required this.index,
    required this.onSelect,
    required this.items,
  });

  final int index;
  final ValueChanged<int> onSelect;
  final List<GymNavItem> items;

  /// Diameter of the dot.
  static const double dot = 5;

  @override
  State<GymNavBar> createState() => _GymNavBarState();
}

class _GymNavBarState extends State<GymNavBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pos = AnimationController.unbounded(
    vsync: this,
    value: widget.index.toDouble(),
  );

  @override
  void didUpdateWidget(GymNavBar old) {
    super.didUpdateWidget(old);
    if (old.index == widget.index) return;
    final to = widget.index.toDouble();
    if (MediaQuery.disableAnimationsOf(context)) {
      _pos.value = to;
    } else {
      _pos.animateWith(
        SpringSimulation(liquidSpring, _pos.value, to, _pos.velocity),
      );
    }
  }

  @override
  void dispose() {
    _pos.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme.labelSmall!;
    final n = widget.items.length;
    const d = GymNavBar.dot;
    const height = 70.0;
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: kBlack,
        border: Border(top: BorderSide(color: kLine)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: height,
          child: LayoutBuilder(
            builder: (context, box) {
              final w = box.maxWidth / n;
              return Stack(
                children: [
                  Row(
                    children: [
                      for (var i = 0; i < n; i++)
                        Expanded(child: _item(i, text)),
                    ],
                  ),
                  AnimatedBuilder(
                    animation: _pos,
                    builder: (context, _) {
                      // Stretch with speed (tabs per second).
                      final v = _pos.velocity.abs();
                      final width = d + math.min(22.0, v * 4.0);
                      final cx = (_pos.value + 0.5) * w;
                      return Positioned(
                        left: cx - width / 2,
                        top: height - 14,
                        width: width,
                        height: d,
                        child: const DecoratedBox(
                          decoration: BoxDecoration(
                            color: kRed,
                            borderRadius: BorderRadius.all(Radius.circular(d)),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _item(int i, TextStyle text) {
    final item = widget.items[i];
    final selected = i == widget.index;
    final fg = selected ? kWhite : kGrey;
    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      excludeSemantics: true,
      child: GestureDetector(
        key: item.key,
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.selectionClick();
          widget.onSelect(i);
        },
        child: Column(
          children: [
            const SizedBox(height: 10),
            Icon(selected ? item.selectedIcon : item.icon, color: fg, size: 24),
            const SizedBox(height: 6),
            Text(
              item.label.toUpperCase(),
              maxLines: 1,
              style: text.copyWith(color: fg),
            ),
          ],
        ),
      ),
    );
  }
}

/// Switching tabs: the new tab fades in, settles from a slight zoom and
/// slides a little from the side it came from.
class TabSwitch extends StatefulWidget {
  const TabSwitch({
    super.key,
    required this.index,
    required this.from,
    required this.child,
  });

  final int index;
  final int from;
  final Widget child;

  @override
  State<TabSwitch> createState() => _TabSwitchState();
}

class _TabSwitchState extends State<TabSwitch>
    with SingleTickerProviderStateMixin {
  late final AnimationController _t = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 320),
    value: 1,
  );

  @override
  void didUpdateWidget(TabSwitch old) {
    super.didUpdateWidget(old);
    if (old.index != widget.index && !MediaQuery.disableAnimationsOf(context)) {
      _t.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _t.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dir = (widget.index - widget.from).sign.toDouble();
    return AnimatedBuilder(
      animation: _t,
      builder: (context, child) {
        final p = Curves.easeOutCubic.transform(_t.value);
        return Opacity(
          opacity: 0.35 + 0.65 * p,
          child: Transform.translate(
            offset: Offset(dir * 24 * (1 - p), 0),
            child: Transform.scale(scale: 0.97 + 0.03 * p, child: child),
          ),
        );
      },
      child: widget.child,
    );
  }
}
