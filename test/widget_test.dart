import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zikr_and_seerah/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ZikrSeerahApp());

    expect(find.text('Welcome to Zikr and Seerah App'), findsOneWidget);
    expect(find.text('0'), findsNothing); // Based on the current simple HomeScreen
  });
}
