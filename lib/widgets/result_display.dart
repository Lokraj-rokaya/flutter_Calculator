import 'package:flutter/material.dart';

/// The box that displays the calculation result or an error
/// message, with its color changing based on [isError].
class ResultDisplay extends StatelessWidget {
  final String message;
  final bool isError;

  const ResultDisplay({
    super.key,
    required this.message,
    required this.isError,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isError ? Colors.red.shade50 : Colors.indigo.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isError ? Colors.red : Colors.indigo,
        ),
      ),
      child: Text(
        message.isEmpty ? "Result will appear here" : message,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: isError ? Colors.red : Colors.indigo.shade900,
        ),
      ),
    );
  }
}