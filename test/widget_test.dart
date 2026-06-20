import 'package:flutter_test/flutter_test.dart';
import 'package:resultats/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ScholarPathApp());
    await tester.pump();
    expect(find.text('Scholar Path'), findsOneWidget);
  });
}
