import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Business Diary UI load test', (WidgetTester tester) async {
    await tester.pumpWidget(const BusinessDiaryApp() as Widget);

    expect(find.text('Mangroliya Tea Shop'), findsOneWidget);
  });
}

class BusinessDiaryApp {
  const BusinessDiaryApp();
}