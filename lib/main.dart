import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF67E8C4),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF11151C),
        useMaterial3: true,
      ),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  static const _keys = [
    'AC',
    '⌫',
    '%',
    '÷',
    '7',
    '8',
    '9',
    '×',
    '4',
    '5',
    '6',
    '−',
    '1',
    '2',
    '3',
    '+',
    '±',
    '0',
    '.',
    '=',
  ];

  String _display = '0';
  double? _storedValue;
  String? _pendingOperator;
  bool _startNewNumber = false;
  bool _hasError = false;

  void _press(String key) {
    setState(() {
      if (key == 'AC') {
        _clear();
      } else if (_hasError) {
        _clear();
        if (_isDigit(key)) _enterDigit(key);
      } else if (_isDigit(key)) {
        _enterDigit(key);
      } else {
        switch (key) {
          case '.':
            _enterDecimal();
          case '⌫':
            _deleteLastDigit();
          case '±':
            _toggleSign();
          case '%':
            _applyPercent();
          case '÷':
          case '×':
          case '−':
          case '+':
            _chooseOperator(key);
          case '=':
            _calculate();
        }
      }
    });
  }

  bool _isDigit(String key) =>
      key.length == 1 && key.codeUnitAt(0) >= 48 && key.codeUnitAt(0) <= 57;

  void _clear() {
    _display = '0';
    _storedValue = null;
    _pendingOperator = null;
    _startNewNumber = false;
    _hasError = false;
  }

  void _enterDigit(String digit) {
    if (_startNewNumber || _display == '0') {
      _display = digit;
      _startNewNumber = false;
      return;
    }

    if (_display.replaceAll(RegExp(r'[^0-9]'), '').length < 15) {
      _display += digit;
    }
  }

  void _enterDecimal() {
    if (_startNewNumber) {
      _display = '0.';
      _startNewNumber = false;
    } else if (!_display.contains('.')) {
      _display += '.';
    }
  }

  void _deleteLastDigit() {
    if (_startNewNumber) {
      _display = '0';
      _startNewNumber = false;
    } else if (_display.length == 1 ||
        (_display.length == 2 && _display.startsWith('-'))) {
      _display = '0';
    } else {
      _display = _display.substring(0, _display.length - 1);
    }
  }

  void _toggleSign() {
    final value = double.tryParse(_display);
    if (value == null || value == 0) return;
    _display = _format(-value);
  }

  void _applyPercent() {
    final value = double.tryParse(_display);
    if (value == null) return;
    _display = _format(value / 100);
    _startNewNumber = true;
  }

  void _chooseOperator(String operator) {
    final currentValue = double.tryParse(_display);
    if (currentValue == null) return;

    if (_pendingOperator != null && !_startNewNumber) {
      if (!_applyPendingOperation(currentValue)) return;
    } else {
      _storedValue = currentValue;
    }

    _pendingOperator = operator;
    _startNewNumber = true;
  }

  void _calculate() {
    final currentValue = double.tryParse(_display);
    if (_pendingOperator == null ||
        _storedValue == null ||
        currentValue == null) {
      return;
    }

    if (_applyPendingOperation(currentValue)) {
      _pendingOperator = null;
      _storedValue = null;
      _startNewNumber = true;
    }
  }

  bool _applyPendingOperation(double currentValue) {
    final firstValue = _storedValue;
    if (firstValue == null) return false;

    final result = switch (_pendingOperator) {
      '+' => firstValue + currentValue,
      '−' => firstValue - currentValue,
      '×' => firstValue * currentValue,
      '÷' when currentValue != 0 => firstValue / currentValue,
      '÷' => double.nan,
      _ => currentValue,
    };

    if (!result.isFinite) {
      _display = 'Cannot divide by zero';
      _storedValue = null;
      _pendingOperator = null;
      _startNewNumber = true;
      _hasError = true;
      return false;
    }

    _display = _format(result);
    _storedValue = result;
    return true;
  }

  String _format(double value) {
    final rounded = double.parse(value.toStringAsPrecision(12));
    if (rounded == rounded.roundToDouble()) {
      return rounded.toInt().toString();
    }
    return rounded.toString();
  }

  Color _keyColor(String key, ColorScheme colors) {
    if (key == '=') return colors.primary;
    if (const {'÷', '×', '−', '+'}.contains(key)) {
      return colors.primaryContainer;
    }
    if (const {'AC', '⌫', '%', '±'}.contains(key)) {
      return const Color(0xFF252C36);
    }
    return const Color(0xFF1A2029);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(Icons.calculate_outlined, color: colors.primary),
                  const SizedBox(width: 10),
                  const Text(
                    'Calculator',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Expanded(
                flex: 2,
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerRight,
                    child: Text(
                      key: const ValueKey('calculator-display'),
                      _display,
                      maxLines: 1,
                      style: TextStyle(
                        color: _hasError ? colors.error : Colors.white,
                        fontSize: _hasError ? 36 : 64,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                flex: 5,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    const crossAxisCount = 4;
                    const rowCount = 5;
                    const crossAxisSpacing = 12.0;
                    const mainAxisSpacing = 12.0;
                    final itemWidth =
                        (constraints.maxWidth -
                            (crossAxisCount - 1) * crossAxisSpacing) /
                        crossAxisCount;
                    final itemHeight =
                        (constraints.maxHeight -
                            (rowCount - 1) * mainAxisSpacing) /
                        rowCount;

                    return GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _keys.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: crossAxisSpacing,
                        mainAxisSpacing: mainAxisSpacing,
                        childAspectRatio: itemWidth / itemHeight,
                      ),
                      itemBuilder: (context, index) {
                        final key = _keys[index];
                        final foreground = key == '='
                            ? colors.onPrimary
                            : (const {'÷', '×', '−', '+'}.contains(key)
                                  ? colors.onPrimaryContainer
                                  : Colors.white);

                        return FilledButton(
                          key: ValueKey('calculator-key-$key'),
                          onPressed: () => _press(key),
                          style: FilledButton.styleFrom(
                            backgroundColor: _keyColor(key, colors),
                            foregroundColor: foreground,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            textStyle: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          child: Text(key),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
