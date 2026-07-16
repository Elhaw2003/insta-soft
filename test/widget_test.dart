import 'package:flutter_test/flutter_test.dart';
import 'package:insta_soft_app/app.dart';

void main() {
  testWidgets('App builds', (WidgetTester tester) async {
    await tester.pumpWidget(const App(isLoggedIn: false));
    await tester.pumpAndSettle();
    expect(find.text('Login'), findsWidgets);
  });
}
