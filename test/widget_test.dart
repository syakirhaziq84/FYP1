import 'package:flutter_test/flutter_test.dart';

import 'package:shariah_loan/main.dart';
import 'package:shariah_loan/screens/login_register.dart';
import 'package:shariah_loan/screens/splashscreen.dart';

void main() {
  testWidgets('App shows splash screen before login', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.byType(LoginScreen), findsNothing);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.text('Welcome Back!'), findsOneWidget);
  });
}
