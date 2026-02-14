
class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String color;
  final String imageUrl;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.color,
    required this.imageUrl, // We will use placeholders or colors if no real images
  });
}

// Mock Data
final List<Product> mockProducts = [
  const Product(
    id: '1',
    name: 'Fluxy Headphones',
    description: 'Premium noise-cancellation with Fluxy styling.',
    price: 199.99,
    color: '0xFF212121', // Dark grey
    imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500&q=80',
  ),
  const Product(
    id: '2',
    name: 'Smart Watch X',
    description: 'Track your fitness with precision.',
    price: 299.00,
    color: '0xFF000000',
    imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500&q=80',
  ),
  const Product(
    id: '3',
    name: 'Gaming Desktop',
    description: 'Ultra-fast response for competitive play.',
    price: 65.00,
    color: '0xFF1A1A1A',
    imageUrl: 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=500&q=80',
  ),
  const Product(
    id: '4',
    name: 'Mechanical Keyboard',
    description: 'Clicky keys for maximum productivity.',
    price: 120.50,
    color: '0xFF37474F',
    imageUrl: 'https://images.unsplash.com/photo-1511467687858-23d96c32e4ae?w=800&q=80',
  ),
  const Product(
    id: '5',
    name: 'Fluxy Sneaker',
    description: 'Walk on air with Fluxy comfort.',
    price: 89.99,
    color: '0xFFDD2C00',
    imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500&q=80',
  ),
  const Product(
    id: '6',
    name: 'Minimal Lamp',
    description: 'Light up your ideas.',
    price: 45.00,
    color: '0xFFE0E0E0',
    imageUrl: 'https://images.unsplash.com/photo-1513506003901-1e6a229e2d15?w=800&q=80',
  ),
];
