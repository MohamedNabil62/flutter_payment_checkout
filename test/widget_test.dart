import 'package:checkout_payment_ui/Features/checkout/presentation/views/my_cart_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('cart screen shows the order summary and the pay button',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: MyCartView()));

    expect(find.text('My Cart'), findsOneWidget);
    expect(find.text('Order Subtotal'), findsOneWidget);
    expect(find.text('Total'), findsOneWidget);
    expect(find.text('Complete Payment'), findsOneWidget);
  });

  testWidgets('tapping Complete Payment opens the payment method sheet',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: MyCartView()));

    await tester.tap(find.text('Complete Payment'));
    await tester.pumpAndSettle();

    expect(find.text('Continue'), findsOneWidget);
  });
}
