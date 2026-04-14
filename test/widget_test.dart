import 'package:flutter_test/flutter_test.dart';

import 'package:shariah_loan/main.dart';

void main() {
  testWidgets('MyApp builds with splash home', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.byType(MyApp), findsOneWidget);

    // SplashScreen schedules navigation after 3s; advance time so tests exit cleanly.
    await tester.pump(const Duration(seconds: 4));
  });
}
