import 'package:flutter/material.dart';

import '../models/product.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.products,
    required this.cartItemCount,
    required this.onAddToCart,
    required this.onOpenProductDetail,
    required this.onOpenCart,
  });

  static const String routeName = '/';

  final List<Product> products;
  final int cartItemCount;
  final ValueChanged<Product> onAddToCart;
  final ValueChanged<Product> onOpenProductDetail;
  final VoidCallback onOpenCart;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = '';

  List<Product> get _filteredProducts {
    final String query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) {
      return widget.products;
    }
    return widget.products
        .where((Product product) {
          final String title = product.title.toLowerCase();
          final String category = product.category.toLowerCase();
          return title.contains(query) || category.contains(query);
        })
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Katalog'),
        actions: <Widget>[
          IconButton(
            onPressed: widget.onOpenCart,
            icon: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                const Icon(Icons.shopping_cart_outlined),
                if (widget.cartItemCount > 0)
                  Positioned(
                    right: -8,
                    top: -6,
                    child: CircleAvatar(
                      radius: 9,
                      backgroundColor: Colors.red,
                      child: Text(
                        '${widget.cartItemCount}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            tooltip: 'Sepet',
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              onChanged: (String value) {
                setState(() {
                  // Arama değeri değişince listeyi yeniden filtreliyoruz.
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Ürün veya kategori ara',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Expanded(
            child: _filteredProducts.isEmpty
                ? const Center(child: Text('Aramaya uygun ürün bulunamadı.'))
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 0.62,
                        ),
                    itemCount: _filteredProducts.length,
                    itemBuilder: (BuildContext context, int index) {
                      final Product product = _filteredProducts[index];
                      return ProductCard(
                        product: product,
                        onTapDetail: () => widget.onOpenProductDetail(product),
                        onAddToCart: () => widget.onAddToCart(product),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
