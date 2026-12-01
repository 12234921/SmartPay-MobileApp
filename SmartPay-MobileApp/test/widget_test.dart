import 'package:flutter_test/flutter_test.dart';
import 'package:smartpay/main.dart';

void main() {
  testWidgets('SmartPay smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SmartPayApp());
    expect(find.text('SmartPay'), findsOneWidget);
    expect(find.text('Start Calculation'), findsOneWidget);
  });
}
