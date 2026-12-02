import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:calculator_flutter/main.dart';

Future<void> _tapKey(WidgetTester tester, String key) async {
  await tester.tap(find.byKey(ValueKey('calculator-key-$key')));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('calculates addition and clears the result', (tester) async {
    await tester.pumpWidget(const CalculatorApp());
    await tester.pumpAndSettle();

    await _tapKey(tester, '2');
    await _tapKey(tester, '+');
    await _tapKey(tester, '3');
    await _tapKey(tester, '=');

    expect(
      tester
          .widget<Text>(find.byKey(const ValueKey('calculator-display')))
          .data,
      '5',
    );

    await _tapKey(tester, 'AC');

    expect(
      tester
          .widget<Text>(find.byKey(const ValueKey('calculator-display')))
          .data,
      '0',
    );
  });

  testWidgets('shows an error when dividing by zero', (tester) async {
    await tester.pumpWidget(const CalculatorApp());
    await tester.pumpAndSettle();

    await _tapKey(tester, '8');
    await _tapKey(tester, '÷');
    await _tapKey(tester, '0');
    await _tapKey(tester, '=');

    expect(
      tester
          .widget<Text>(find.byKey(const ValueKey('calculator-display')))
          .data,
      'Cannot divide by zero',
    );
  });
}
