import 'package:flutter/material.dart';
import 'package:fluxy/fluxy.dart';
import '../state/shop_state.dart';

class CheckoutScreen extends StatelessWidget {
  CheckoutScreen({super.key});

  final address = fluxField('').required();
  final payment = fluxField('').required().minLength(16, 'Invalid card number');

  late final form = fluxForm({
    'address': address,
    'payment': payment,
  });

  final isProcessing = flux(false);

  Future<void> placeOrder(BuildContext context) async {
    isProcessing.value = true;

    await Future.delayed(const Duration(seconds: 2));

    clearCart();

    isProcessing.value = false;

    Fx.toast.success('Order Placed Successfully!');

    Fluxy.offAll('/catalog');
  }

  @override
  Widget build(BuildContext context) {
    return Fx.scaffold(
      appBar: Fx.appBar(title: 'Checkout'),
      body: Fx.form(
        form: form,
        onSubmit: () => placeOrder(context),
        child: Fx.col(
          gap: 16,
          children: [
            Fx.text('Payment Details').font.lg.bold().mb(16),

            Fx.input(
              signal: address,
              placeholder: 'Shipping Address',
            ),

            Fx.input(
              signal: payment,
              placeholder: 'Credit Card Number',
              keyboardType: TextInputType.number,
              obscureText: true,
            ),

            Fx.gap(24),

            Fx.cond(
              isProcessing,
              Fx.center(
                child: const CircularProgressIndicator(),
              ).h(52),
              Fx.primaryButton(
                'Place Order',
                onTap: () {
                  if (form.validate()) {
                    placeOrder(context);
                  }
                },
              ).h(52).rounded(12).animate(scale: 0.96),
            ),
          ],
        )
            .p(24)
            .m(16)
            .bg(Theme.of(context).cardColor)
            .rounded(24)
            .shadow.md,
      ),
    );
  }
}
