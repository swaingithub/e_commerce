import 'package:flutter/material.dart';
import 'package:fluxy/fluxy.dart';
import '../models/product.dart';
import '../state/shop_state.dart' as state;

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Fx.scaffold(
      appBar: Fx.appBar(title: 'Cart'),
      body: Fx.col(
        children: [
          /// Cart List
          Fx(
            () => Fx.list(
              itemCount: state.cartItems.value.length,
              itemBuilder: (_, i) =>
                  CartItemTile(product: state.cartItems.value[i]),
            ),
          ).expand(),

          /// Bottom Total + Checkout Bar
          Fx.row(
            justify: MainAxisAlignment.spaceBetween,
            children: [
              Fx(
                () => Fx.text(
                  'Total: \$${state.cartTotal.toStringAsFixed(2)}',
                ).font.lg.bold(),
              ),
              Fx.primaryButton(
                'Checkout',
                onTap: () {
                  if (state.cartItems.value.isEmpty) {
                    Fx.toast.warning('Your cart is empty');
                  } else {
                    Fluxy.to('/checkout');
                  }
                },
              ),
            ],
          )
              .p(20)
              .bg(Theme.of(context).cardColor)
              .shadow.md
              .animate(slide: const Offset(0, 40), duration: 400.ms),
        ],
      ),
    );
  }
}

class CartItemTile extends StatelessWidget {
  final Product product;

  const CartItemTile({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Fx.row(
      gap: 12,
      children: [
        Fx.image(
          product.imageUrl,
          fit: BoxFit.cover,
        ).size(80).rounded(12),
        Fx.col(
          items: CrossAxisAlignment.start,
          children: [
            Fx.text(product.name).font.md.bold(),
            Fx.text('\$${product.price.toStringAsFixed(2)}').color(Colors.grey),
          ],
        ).expand(),
        Fx.icon(Icons.delete_outline, color: Colors.red).onTap(() {
          state.remove(product);
          Fx.toast.info('Removed ${product.name}');
        }),
      ],
    )
        .p(12)
        .m(12)
        .bg(Theme.of(context).cardColor)
        .rounded(16)
        .shadow.sm
        .animate(slide: const Offset(20, 0), fade: 0.0);
  }
}
