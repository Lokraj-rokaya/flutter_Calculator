/// Holds the outcome of a calculation: either a formatted
/// result string, or an error message if something went wrong.
class CalculationResult {
  final String message;
  final bool isError;

  CalculationResult({required this.message, required this.isError});
}

/// Contains the core arithmetic logic, kept separate from the UI.
class CalculatorService {
  static CalculationResult calculate({
    required String input1,
    required String input2,
    required String operation,
  }) {
    if (input1.isEmpty || input2.isEmpty) {
      return CalculationResult(
        message: "Please enter both numbers",
        isError: true,
      );
    }

    final double? num1 = double.tryParse(input1);
    final double? num2 = double.tryParse(input2);

    if (num1 == null || num2 == null) {
      return CalculationResult(
        message: "Please enter valid numbers",
        isError: true,
      );
    }

    double answer = 0;
    String symbol = "";

    switch (operation) {
      case "add":
        answer = num1 + num2;
        symbol = "+";
        break;
      case "subtract":
        answer = num1 - num2;
        symbol = "-";
        break;
      case "multiply":
        answer = num1 * num2;
        symbol = "*";
        break;
      case "divide":
        if (num2 == 0) {
          return CalculationResult(
            message: "Cannot divide by zero",
            isError: true,
          );
        }
        answer = num1 / num2;
        symbol = "/";
        break;
      default:
        return CalculationResult(
          message: "Unknown operation",
          isError: true,
        );
    }

    return CalculationResult(
      message: "$num1 $symbol $num2 = $answer",
      isError: false,
    );
  }
}