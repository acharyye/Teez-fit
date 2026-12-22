import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'theme.dart';

/// A row of single-choice chips: one tap = one fact (spec 04 §2).
/// Tapping the selected chip again clears it when [allowClear] is set.
class ChoiceRow<T> extends StatelessWidget {
  const ChoiceRow({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
    this.label,
    this.allowClear = true,
    this.expand = true,
    this.keyPrefix,
    this.marked,
  });

  final Map<T, String> options;
  final T? selected;

  /// A target option, outlined in red whether or not it is selected (the
  /// target RIR in a set row; owner, 22 Dec).
  final T? marked;
  final ValueChanged<T?> onSelected;
  final String? label;
  final bool allowClear;
  final bool expand;

  /// Keys the chips as '$keyPrefix-$value' (for tests).
  final String? keyPrefix;

  @override
  Widget build(BuildContext context) {
    final chips = [
      for (final e in options.entries)
        Padding(
          padding: EdgeInsets.only(right: expand ? 4 : 6),
          child: ChoiceChip(
            key: keyPrefix == null ? null : ValueKey('$keyPrefix-${e.key}'),
            // In an expanded row every chip gets an equal share of the width,
            // so labels scale down instead of overflowing on narrow phones.
            padding: expand
                ? const EdgeInsets.symmetric(horizontal: 2, vertical: 10)
                : null,
            labelPadding: expand
                ? const EdgeInsets.symmetric(horizontal: 2)
                : null,
            label: expand
                ? SizedBox(
                    width: double.infinity,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(e.value),
                    ),
                  )
                : Text(e.value),
            showCheckmark: false,
            side: marked == e.key
                ? const BorderSide(color: kRed, width: 1.5)
                : null,
            selected: selected == e.key,
            onSelected: (on) {
              HapticFeedback.selectionClick();
              onSelected(on ? e.key : (allowClear ? null : e.key));
            },
          ),
        ),
    ];
    final row = expand
        ? Row(children: [for (final c in chips) Expanded(child: c)])
        : Wrap(runSpacing: 6, children: chips);
    if (label == null) return row;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text(label!.toUpperCase(), style: kLabelStyle),
        ),
        row,
      ],
    );
  }
}

/// [−] value [+] with large buttons; no keyboard.
class NumberStepper extends StatelessWidget {
  const NumberStepper({
    super.key,
    required this.value,
    required this.onChanged,
    this.step = 1,
    this.min = 0,
    this.max = 30,
    this.format,
    this.keyPrefix,
    this.gap = kGapM,
  });

  final num value;
  final ValueChanged<num> onChanged;
  final num step;
  final num min;
  final num max;
  final String Function(num)? format;
  final String? keyPrefix;

  /// Space between each button and the value (smaller in the set rows).
  final double gap;

  @override
  Widget build(BuildContext context) {
    final text = format?.call(value) ?? '$value';
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _btn(
          context,
          Icons.remove,
          value - step >= min - 1e-9,
          () => onChanged(value - step),
          'minus',
        ),
        // Room between the buttons and the value (owner, 18 Nov).
        SizedBox(width: gap),
        ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 40),
          // The number in dot digits, a unit after it in small mono.
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(text: text.split(' ').first, style: numberStyle(28)),
                if (text.contains(' '))
                  TextSpan(
                    text: ' ${text.substring(text.indexOf(' ') + 1)}',
                    style: const TextStyle(
                      fontFamily: kFontMono,
                      fontSize: 12,
                      color: kGrey,
                    ),
                  ),
              ],
            ),
            key: keyPrefix == null ? null : ValueKey('$keyPrefix-value'),
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(width: gap),
        _btn(
          context,
          Icons.add,
          value + step <= max + 1e-9,
          () => onChanged(value + step),
          'plus',
        ),
      ],
    );
  }

  Widget _btn(
    BuildContext context,
    IconData icon,
    bool enabled,
    VoidCallback f,
    String k,
  ) => SizedBox(
    width: kTarget,
    height: kTarget,
    child: IconButton.outlined(
      key: keyPrefix == null ? null : ValueKey('$keyPrefix-$k'),
      style: IconButton.styleFrom(
        side: const BorderSide(color: kLineStrong),
        backgroundColor: kBlack,
      ),
      onPressed: enabled
          ? () {
              HapticFeedback.selectionClick();
              f();
            }
          : null,
      icon: Icon(icon),
    ),
  );
}

/// kg with at most two decimals, no trailing zeros: 7.5, 8.75, 52.
String kg(num v) {
  var s = v.toStringAsFixed(2);
  if (s.contains('.')) s = s.replaceFirst(RegExp(r'\.?0+$'), '');
  return s == '-0' ? '0' : s;
}

String mmss(Duration d) {
  final m = d.inMinutes;
  final s = d.inSeconds % 60;
  return '$m:${s.toString().padLeft(2, '0')}';
}
