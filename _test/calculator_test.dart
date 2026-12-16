import 'package:flutter_test/flutter_test.dart';

import 'package:top_tests/calculator.dart';

void main() {
  const calculator = Calculator();

  group('add', () {
    test('sums two numbers', () {
      expect(calculator.add(2, 3), 5);
    });

    test('handles negative numbers', () {
      expect(calculator.add(2, -3), -1);
    });
  });

  group('subtract', () {
    test('subtracts the second number from the first', () {
      expect(calculator.subtract(5, 3), 2);
    });

    test('can go below zero', () {
      expect(calculator.subtract(0, 1), -1);
    });
  });

  group('multiply', () {
    test('multiplies two numbers', () {
      expect(calculator.multiply(4, 3), 12);
    });

    test('returns zero when multiplying by zero', () {
      expect(calculator.multiply(4, 0), 0);
    });
  });

  group('divide', () {
    test('divides evenly', () {
      expect(calculator.divide(12, 3), 4);
    });

    test('truncates towards zero', () {
      expect(calculator.divide(7, 2), 3);
      expect(calculator.divide(-7, 2), -3);
    });

    test('throws an ArgumentError when dividing by zero', () {
      expect(() => calculator.divide(1, 0), throwsArgumentError);
    });
  });

  test('negate flips the sign', () {
    expect(calculator.negate(5), -5);
    expect(calculator.negate(-5), 5);
    expect(calculator.negate(0), 0);
  });
}
