import 'package:flutter/material.dart';
import 'package:fluxy/fluxy.dart';
import '../models/product.dart';
import '../state/shop_state.dart' as state;

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Fx.scaffold(
      appBar: Fx.appBar(
        title: 'Fluxy Store',
        actions: [
          Fx(
            () => Fx.badge(
              label: state.cartItems.value.isNotEmpty
                  ? '${state.cartItems.value.length}'
                  : null,
              child: Fx.icon(Icons.shopping_cart).onTap(() => Fluxy.to('/cart')),
            ),
          ).mr(16),
        ],
      ),
      body: Fx.grid.cards(
        childAspectRatio: 0.75,
        children: Fx.stagger(
          mockProducts.map((p) => ProductCard(product: p)).toList(),
        ),
      ).p(16),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Fx.box(
      child: Fx.col(
        items: CrossAxisAlignment.start,
        children: [
          Fx.image(
            product.imageUrl,
            fit: BoxFit.cover,
            radius: 16,
          ).expand(),
          Fx.col(
            items: CrossAxisAlignment.start,
            gap: 4,
            children: [
              Fx.text(product.name).font.md.bold(),
              Fx.text('\$${product.price.toStringAsFixed(2)}')
                  .font.sm.color(Colors.green),
              Fx.button(
                'Add to Cart',
                onTap: () {
                  state.addToCart(product);
                  Fx.toast.success('Added ${product.name} to cart!');
                },
              ).wFull().h(40).mt(8).animate(fade: 0.5, slide: const Offset(0, 10)),
            ],
          ).p(12),
        ],
      ),
    ).bg(Theme.of(context).cardColor).rounded(16).shadow.sm.animate(
      scale: 0.95,
      duration: 300.ms,
    );
  }
}
