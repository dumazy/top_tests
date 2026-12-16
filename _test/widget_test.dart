// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:top_tests/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that our counter starts at 0.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '+' icon and trigger a frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify that our counter has incremented.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('Counter can be doubled, decremented, halved and reset', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    Future<void> tapAndExpect(Finder button, String value) async {
      await tester.tap(button);
      await tester.pump();
      expect(find.text(value), findsOneWidget);
    }

    await tapAndExpect(find.byIcon(Icons.add), '1');
    await tapAndExpect(find.text('×2'), '2');
    await tapAndExpect(find.text('×2'), '4');
    await tapAndExpect(find.text('−1'), '3');
    await tapAndExpect(find.text('÷2'), '1');
    await tapAndExpect(find.text('Reset'), '0');
  });

  testWidgets('± button flips the sign of the counter', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    await tester.tap(find.text('±'));
    await tester.pump();
    expect(find.text('-1'), findsOneWidget);

    await tester.tap(find.text('±'));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
  });
}
