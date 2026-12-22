import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/shared/dots.dart';
import 'package:gym_app/shared/theme.dart';

/// Owner, 24 Nov: the supplements' FilterChips were white text on a white
/// selected chip. A selected chip's label must contrast with its fill.
void main() {
  Color labelColor(WidgetTester t, String text) {
    final p = t.renderObject<RenderParagraph>(find.text(text));
    return p.text.style!.color!;
  }

  testWidgets('selected chips have black labels, others white', (t) async {
    await t.pumpWidget(
      MaterialApp(
        theme: gymTheme(Brightness.dark),
        home: Scaffold(
          body: Wrap(
            children: [
              FilterChip(
                label: const Text('Creatine'),
                selected: true,
                onSelected: (_) {},
              ),
              FilterChip(
                label: const Text('Omega-3'),
                selected: false,
                onSelected: (_) {},
              ),
              ChoiceChip(
                label: const Text('good'),
                selected: true,
                onSelected: (_) {},
              ),
            ],
          ),
        ),
      ),
    );
    expect(labelColor(t, 'Creatine'), kBlack);
    expect(labelColor(t, 'Omega-3'), kWhite);
    expect(labelColor(t, 'good'), kBlack);
  });

  test('rest ring: a red hand goes round once in 2:00, then all red', () {
    expect(restRingState(null), (filled: 0, hand: null, allRed: false));
    expect(restRingState(Duration.zero), (filled: 0, hand: 0, allRed: false));
    // One dot every 2 s; the dots passed are white.
    expect(restRingState(const Duration(seconds: 5)), (
      filled: 2,
      hand: 2,
      allRed: false,
    ));
    expect(restRingState(const Duration(seconds: 61)), (
      filled: 30,
      hand: 30,
      allRed: false,
    ));
    expect(restRingState(const Duration(seconds: 119)), (
      filled: 59,
      hand: 59,
      allRed: false,
    ));
    expect(restRingState(const Duration(minutes: 2)), (
      filled: 60,
      hand: null,
      allRed: true,
    ));
    expect(restRingState(const Duration(minutes: 7)).allRed, isTrue);
  });
}
