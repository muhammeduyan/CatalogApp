import 'package:flutter/material.dart';

import 'data/sample_products.dart';
import 'models/product.dart';
import 'screens/cart_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';

void main() {
  runApp(const MiniCatalogApp());
}

class MiniCatalogApp extends StatefulWidget {
  const MiniCatalogApp({super.key});

  @override
  State<MiniCatalogApp> createState() => _MiniCatalogAppState();
}

class _MiniCatalogAppState extends State<MiniCatalogApp> {
  final List<Product> _cartItems = <Product>[];

  void _addToCart(Product product) {
    setState(() {
      // Sepet değişikliğini ekrana yansıtmak için setState kullanıyoruz.
      _cartItems.add(product);
    });
  }

  Future<void> _openProductDetail(BuildContext context, Product product) async {
    // Seçilen ürünü route arguments ile detay sayfasına taşıyoruz.
    final Object? result = await Navigator.pushNamed(
      context,
      ProductDetailScreen.routeName,
      arguments: product,
    );

    if (result is Product) {
      _addToCart(result);
      if (!context.mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${result.title} sepete eklendi.')),
      );
    }
  }

  void _openCart(BuildContext context) {
    Navigator.pushNamed(
      context,
      CartScreen.routeName,
      arguments: List<Product>.from(_cartItems),
    );
  }

  Route<dynamic> _onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case ProductDetailScreen.routeName:
        final Object? args = settings.arguments;
        if (args is Product) {
          return MaterialPageRoute<void>(
            builder: (_) => ProductDetailScreen(product: args),
            settings: settings,
          );
        }
        return _buildErrorRoute('Ürün bilgisi bulunamadı.');
      case CartScreen.routeName:
        final Object? args = settings.arguments;
        final List<Product> cartItems = args is List<Product>
            ? args
            : _cartItems;
        return MaterialPageRoute<void>(
          builder: (_) => CartScreen(cartItems: cartItems),
          settings: settings,
        );
      default:
        return _buildErrorRoute('Sayfa bulunamadı.');
    }
  }

  Route<dynamic> _buildErrorRoute(String message) {
    return MaterialPageRoute<void>(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Hata')),
        body: Center(child: Text(message)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mini Katalog',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        scaffoldBackgroundColor: Colors.grey.shade100,
        useMaterial3: true,
      ),
      initialRoute: HomeScreen.routeName,
      routes: <String, WidgetBuilder>{
        HomeScreen.routeName: (BuildContext homeContext) => HomeScreen(
          products: sampleProducts,
          cartItemCount: _cartItems.length,
          onAddToCart: _addToCart,
          onOpenCart: () => _openCart(homeContext),
          onOpenProductDetail: (Product product) =>
              _openProductDetail(homeContext, product),
        ),
      },
      onGenerateRoute: _onGenerateRoute,
    );
  }
}
