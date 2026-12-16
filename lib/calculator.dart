/// Integer arithmetic used by the counter, kept free of Flutter dependencies
/// so it can be covered by plain unit tests.
class Calculator {
  const Calculator();

  int add(int a, int b) => a + b;

  int subtract(int a, int b) => a - b;

  int multiply(int a, int b) => a * b;

  /// Divides [a] by [b], truncating the result towards zero.
  ///
  /// Throws an [ArgumentError] if [b] is zero.
  int divide(int a, int b) {
    if (b == 0) {
      throw ArgumentError.value(b, 'b', 'Cannot divide by zero');
    }
    return a ~/ b;
  }

  int negate(int a) => -a;
}
