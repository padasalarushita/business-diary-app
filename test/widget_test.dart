import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// તમારી પ્રોજેક્ટ ફાઈલનું નામ અહીં ચેક કરી લેવું
import 'package:business_diary/main.dart';

void main() {
  testWidgets('Business Diary UI load test', (WidgetTester tester) async {
    // અહીં MyApp ની જગ્યાએ BusinessDiaryApp લખ્યું છે જેથી એરર જતી રહે
    await tester.pumpWidget(const BusinessDiaryApp() as Widget);

    // ચેક કરે છે કે "Mangroliya Tea Shop" સ્ક્રીન પર દેખાય છે કે નહીં
    expect(find.text('Mangroliya Tea Shop'), findsOneWidget);
  });
}

class BusinessDiaryApp {
  const BusinessDiaryApp();
}