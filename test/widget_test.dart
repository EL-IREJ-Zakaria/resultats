// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:nqti/main.dart';

void main() {
  testWidgets('App boots to Home', (WidgetTester tester) async {
    await tester.pumpWidget(const NqtiApp());
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Nqti'), findsWidgets);

    // Dispose the tree and allow delayed animation timers to complete.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });
}
