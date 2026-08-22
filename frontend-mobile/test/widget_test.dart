import 'package:flutter_test/flutter_test.dart';
import 'package:sehatsetu/main.dart'; // Imports your updated main file

void main() {
  testWidgets('SehatSetu Smoke Test', (WidgetTester tester) async {
    // This boots up your actual app class smoothly without calling old classes
    await tester.pumpWidget(const SehatSetuApp());
    expect(find.text('Nabha Rural Health Enrollment'), findsOneWidget);
  });
}