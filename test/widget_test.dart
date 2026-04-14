import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:shariah_loan/main.dart';

void main() {
  testWidgets('App launches and shows splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
