import 'package:flutter_test/flutter_test.dart';
import 'package:lab4/main.dart';

void main() {
  testWidgets('Lab 4 home shows exercises', (WidgetTester tester) async {
    await tester.pumpWidget(const Lab4App());

    expect(find.text('Lab 4 – Flutter UI Fundamentals'), findsOneWidget);
    expect(find.text('Exercise 1 – Core Widgets Demo'), findsOneWidget);
  });
}
