import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:shariah_loan/main.dart';

void main() {
  testWidgets('App renders SplashScreen on launch', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // SplashScreen shows a CircularProgressIndicator while the timer runs
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
