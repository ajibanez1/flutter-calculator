import 'package:flutter/material.dart';
import 'package:expressions/expressions.dart';


void main() {
  runApp(const CalculatorApp());
}


class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Simple Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const CalculatorScreen(),
    );
  }
}


class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _expression = '';
  String _result = '';
  String _accumulator = '';

  void _onButtonPressed(String value) {
    setState(() {
      if (value == 'C') {
        _expression = '';
        _result = '';
        _accumulator = '';
      } else if (value == '⌫') {
        if (_expression.isNotEmpty) {
          _expression = _expression.substring(0, _expression.length - 1);
        }
      } else if (value == '=') {
        try {
          final exp = Expression.parse(_expression.replaceAll('×', '*').replaceAll('÷', '/'));
          final evaluator = const ExpressionEvaluator();
          final evalResult = evaluator.eval(exp, {});
          _result = evalResult.toString();
          _accumulator = '$_expression = $_result';
          _expression = _result;
        } catch (e) {
          _result = 'Error';
          _accumulator = '$_expression = Error';
          _expression = '';
        }
      } else {
        if (_result.isNotEmpty && '0123456789'.contains(value)) {
          // Start new expression after result if digit pressed
          _expression = value;
          _result = '';
          _accumulator = '';
        } else {
          _expression += value;
        }
      }
    });
  }

  Widget _buildButton(String text, {Color? color, Color? textColor, double fontSize = 24}) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: SizedBox(
        width: 70,
        height: 70,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Colors.white,
            foregroundColor: textColor ?? Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 2,
          ),
          onPressed: () => _onButtonPressed(text),
          child: Text(
            text,
            style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50],
      appBar: AppBar(
        backgroundColor: Colors.blueGrey[700],
        title: const Text('Simple Calculator', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        elevation: 2,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
            color: Colors.blueGrey[100],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  _accumulator.isNotEmpty ? _accumulator : _expression,
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black87),
                  textAlign: TextAlign.right,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (_result.isNotEmpty && _result != 'Error')
                  Text(
                    _result,
                    style: const TextStyle(fontSize: 22, color: Colors.green, fontWeight: FontWeight.w500),
                    textAlign: TextAlign.right,
                  ),
                if (_result == 'Error')
                  const Text(
                    'Invalid Expression',
                    style: TextStyle(fontSize: 20, color: Colors.red, fontWeight: FontWeight.w500),
                    textAlign: TextAlign.right,
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildButton('7'),
                    _buildButton('8'),
                    _buildButton('9'),
                    _buildButton('÷', color: Colors.blueGrey[200], textColor: Colors.blue[900]),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildButton('4'),
                    _buildButton('5'),
                    _buildButton('6'),
                    _buildButton('×', color: Colors.blueGrey[200], textColor: Colors.blue[900]),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildButton('1'),
                    _buildButton('2'),
                    _buildButton('3'),
                    _buildButton('-', color: Colors.blueGrey[200], textColor: Colors.blue[900]),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildButton('0'),
                    _buildButton('C', color: Colors.red[200], textColor: Colors.red[900]),
                    _buildButton('⌫', color: Colors.orange[200], textColor: Colors.orange[900]),
                    _buildButton('=', color: Colors.green[200], textColor: Colors.green[900]),
                    _buildButton('+', color: Colors.blueGrey[200], textColor: Colors.blue[900]),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
