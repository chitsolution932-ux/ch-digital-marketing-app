import 'package:flutter_test/flutter_test.dart';
import 'package:ch_digital_app/main.dart';

void main() {
  testWidgets('CH Digital Marketing app renders shell and navigates tabs',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ChDigitalApp());
    // Wait past the 1.45s splash gate
    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();

    // Home screen renders hero & brand stats
    expect(find.textContaining('Meet Tomorrow'), findsOneWidget);
    expect(find.text('637+'), findsOneWidget);

    // Navigate to App Demos tab
    await tester.tap(find.text('App Demos'));
    await tester.pumpAndSettle();
    expect(find.textContaining('LuxeStore Jaipur'), findsOneWidget);

    // Navigate to Plans tab (verify zero payment gateway messaging)
    await tester.tap(find.text('Plans'));
    await tester.pumpAndSettle();
    expect(find.textContaining('NO PAYMENT GATEWAY'), findsOneWidget);
  });
}
