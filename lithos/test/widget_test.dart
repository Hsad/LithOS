import 'package:flutter_test/flutter_test.dart';
import 'package:lithos/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const LithOSApp());
    // Just verify it renders without crashing
    expect(find.byType(LithOSApp), findsOneWidget);
  });
}
