import 'package:fluxy/fluxy.dart';
import '../models/product.dart';

/// Global reactive cart store
class CartStore {
  final items = flux<List<Product>>([]);

  /// Derived reactive value
  double get total =>
      items.value.fold(0.0, (sum, item) => sum + item.price);

  void add(Product product) {
    items.value = [...items.value, product];
  }

  void remove(Product product) {
    items.value = items.value.where((p) => p != product).toList();
  }

  void clear() {
    items.value = [];
  }
}

final cart = CartStore();
final cartItems = cart.items;
double get cartTotal => cart.total;

// Exposed actions for global access
void addToCart(Product product) => cart.add(product);
void removeFromCart(Product product) => cart.remove(product);
void remove(Product product) => cart.remove(product); // Alias for convenience
void clearCart() => cart.clear();
