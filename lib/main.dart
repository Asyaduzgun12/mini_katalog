import 'package:flutter/material.dart';
import 'models/product.dart';
import 'screens/cart_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MiniKatalogApp());
}

class MiniKatalogApp extends StatefulWidget {
  const MiniKatalogApp({super.key});

  @override
  State<MiniKatalogApp> createState() => _MiniKatalogAppState();
}

class _MiniKatalogAppState extends State<MiniKatalogApp> {
  final Map<int, int> _cart = {};

  void _addToCart(Product product) {
    setState(() {
      _cart[product.id] = (_cart[product.id] ?? 0) + 1;
    });
  }

  void _removeOneFromCart(int productId) {
    setState(() {
      final current = _cart[productId] ?? 0;
      if (current <= 1) {
        _cart.remove(productId);
      } else {
        _cart[productId] = current - 1;
      }
    });
  }

  void _deleteProductFromCart(int productId) {
    setState(() {
      _cart.remove(productId);
    });
  }

  void _clearCart() {
    setState(() {
      _cart.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF2563EB),
        fontFamily: 'Roboto',
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute<void>(
              builder: (_) => HomeScreen(
                cart: _cart,
                onAddToCart: _addToCart,
              ),
            );
          case '/detail':
            final product = settings.arguments as Product;
            return MaterialPageRoute<void>(
              builder: (_) => DetailScreen(
                product: product,
                onAddToCart: _addToCart,
              ),
            );
          case '/cart':
            return MaterialPageRoute<void>(
              builder: (_) => CartScreen(
                cart: _cart,
                onAddToCart: _addToCart,
                onRemoveOne: _removeOneFromCart,
                onDeleteProduct: _deleteProductFromCart,
                onClearCart: _clearCart,
              ),
            );
          default:
            return MaterialPageRoute<void>(
              builder: (_) => HomeScreen(
                cart: _cart,
                onAddToCart: _addToCart,
              ),
            );
        }
      },
    );
  }
}