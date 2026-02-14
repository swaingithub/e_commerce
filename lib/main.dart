
import 'package:flutter/material.dart';
import 'package:fluxy/fluxy.dart';
import 'screens/catalog_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/checkout_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FluxyPersistence.init();
  runApp(const ECommerceApp());
}

class ECommerceApp extends StatelessWidget {
  const ECommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return FluxyApp(
      title: 'Fluxy E-Commerce',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
        ),
      ),
      darkTheme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal, brightness: Brightness.dark),
      ),
      initialRoute: FxRoute(path: '/', builder: (context, params) => const CatalogScreen()),
      routes: [
        FxRoute(path: '/', builder: (context, params) => const CatalogScreen()),
        FxRoute(path: '/cart', builder: (context, params) => const CartScreen()),
        FxRoute(path: '/checkout', builder: (context, params) => CheckoutScreen()),
        FxRoute(path: '/catalog', builder: (context, params) => const CatalogScreen()), // Added alias for clear navigation
      ],
    );
  }
}
