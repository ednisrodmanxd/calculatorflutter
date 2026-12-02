import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:calculator_flutter/main.dart';

void main() {
  testWidgets('calculates addition and clears the result', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await tester.tap(find.text('2'));
    await tester.tap(find.text('+'));
    await tester.tap(find.text('3'));
    await tester.tap(find.text('='));
    await tester.pump();

    expect(
      find.descendant(
        of: find.byKey(const ValueKey('calculator-display')),
        matching: find.text('5'),
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('AC'));
    await tester.pump();

    expect(
      find.descendant(
        of: find.byKey(const ValueKey('calculator-display')),
        matching: find.text('0'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('shows an error when dividing by zero', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await tester.tap(find.text('8'));
    await tester.tap(find.text('÷'));
    await tester.tap(find.text('0'));
    await tester.tap(find.text('='));
    await tester.pump();

    expect(
      find.descendant(
        of: find.byKey(const ValueKey('calculator-display')),
        matching: find.text('Cannot divide by zero'),
      ),
      findsOneWidget,
    );
  });
}
