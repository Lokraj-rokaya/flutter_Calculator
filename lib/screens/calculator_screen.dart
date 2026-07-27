import 'package:flutter/material.dart';
import '../services/calculator_service.dart';
import '../widgets/operation_button.dart';
import '../widgets/result_display.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController _num1Controller = TextEditingController();
  final TextEditingController _num2Controller = TextEditingController();

  String _result = "";
  bool _hasError = false;

  void _calculate(String operation) {
    final CalculationResult result = CalculatorService.calculate(
      input1: _num1Controller.text,
      input2: _num2Controller.text,
      operation: operation,
    );

    setState(() {
      _result = result.message;
      _hasError = result.isError;
    });
  }

  void _clear() {
    setState(() {
      _num1Controller.clear();
      _num2Controller.clear();
      _result = "";
      _hasError = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo.shade50,
      appBar: AppBar(
        title: const Text("Dart Calculator"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      "Enter two numbers",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Input field 1
                    TextField(
                      controller: _num1Controller,
                      keyboardType: const TextInputType.numberWithOptions(
                          decimal: true, signed: true),
                      decoration: InputDecoration(
                        labelText: "First Number",
                        prefixIcon: const Icon(Icons.looks_one),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Input field 2
                    TextField(
                      controller: _num2Controller,
                      keyboardType: const TextInputType.numberWithOptions(
                          decimal: true, signed: true),
                      decoration: InputDecoration(
                        labelText: "Second Number",
                        prefixIcon: const Icon(Icons.looks_two),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Operation buttons
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 2.5,
                      children: [
                        OperationButton(
                          label: "Add",
                          icon: Icons.add,
                          color: Colors.green,
                          onPressed: () => _calculate("add"),
                        ),
                        OperationButton(
                          label: "Subtract",
                          icon: Icons.remove,
                          color: Colors.orange,
                          onPressed: () => _calculate("subtract"),
                        ),
                        OperationButton(
                          label: "Multiply",
                          icon: Icons.close,
                          color: Colors.blue,
                          onPressed: () => _calculate("multiply"),
                        ),
                        OperationButton(
                          label: "Divide",
                          icon: Icons.percent,
                          color: Colors.purple,
                          onPressed: () => _calculate("divide"),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Clear button
                    OutlinedButton.icon(
                      onPressed: _clear,
                      icon: const Icon(Icons.refresh),
                      label: const Text("Clear"),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Result display
                    ResultDisplay(message: _result, isError: _hasError),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _num1Controller.dispose();
    _num2Controller.dispose();
    super.dispose();
  }
}