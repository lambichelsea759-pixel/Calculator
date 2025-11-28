import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String output = "0";
  String input = "";
  double num1 = 0;
  String operand = "";

  void buttonPressed(String value) {
    setState(() {
      if (value == "C") {
        input = "";
        output = "0";
        num1 = 0;
        operand = "";
      } else if (value == "+" || value == "-" || value == "×" || value == "÷") {
        num1 = double.tryParse(output) ?? 0;
        operand = value;
        input = "";
        output = "$num1 $operand";
      } else if (value == "=") {
        double num2 = double.tryParse(input) ?? 0;
        double result = 0;

        switch (operand) {
          case "+":
            result = num1 + num2;
            break;
          case "-":
            result = num1 - num2;
            break;
          case "×":
            result = num1 * num2;
            break;
          case "÷":
            if (num2 != 0) result = num1 / num2;
            break;
        }

        output = result.toString();
        input = "";
        operand = "";
      } else {
        input += value;
        output = input;
      }
    });
  }

  Widget buildButton(String text, Color color) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: const EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () => buttonPressed(text),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 28,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24),
              child: Text(
                output,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Row(
            children: [
              buildButton("7", Colors.grey.shade800),
              buildButton("8", Colors.grey.shade800),
              buildButton("9", Colors.grey.shade800),
              buildButton("÷", Colors.orange),
            ],
          ),
          Row(
            children: [
              buildButton("4", Colors.grey.shade800),
              buildButton("5", Colors.grey.shade800),
              buildButton("6", Colors.grey.shade800),
              buildButton("×", Colors.orange),
            ],
          ),
          Row(
            children: [
              buildButton("1", Colors.grey.shade800),
              buildButton("2", Colors.grey.shade800),
              buildButton("3", Colors.grey.shade800),
              buildButton("-", Colors.orange),
            ],
          ),
          Row(
            children: [
              buildButton("C", Colors.redAccent),
              buildButton("0", Colors.grey.shade800),
              buildButton("=", Colors.green),
              buildButton("+", Colors.orange),
            ],
          ),
        ],
      ),
    );
  }
}
