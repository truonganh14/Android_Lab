import 'package:flutter_test/flutter_test.dart';
import 'package:lab1/main.dart';

void main() {
  testWidgets('Lab1 app shows product list', (WidgetTester tester) async {
    await tester.pumpWidget(const Lab1App());
    expect(find.text('Lab 1 – Product Class'), findsOneWidget);
  });
}
