import 'package:flutter_test/flutter_test.dart';
import 'package:tamjid_wali/main.dart';

void main() {
  testWidgets('Tamjid Wali app boots successfully and renders branding',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TamjidWaliApp());
    expect(find.text('TAMJID WALI'), findsOneWidget);
    expect(find.text('PORTAL DIGITAL WALI SANTRI'), findsOneWidget);

    // Pump past the splash delay
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });
}
