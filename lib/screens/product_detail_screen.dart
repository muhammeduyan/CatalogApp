import 'package:flutter/material.dart';

import '../models/product.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required this.product});

  static const String routeName = '/product-detail';

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ürün Detayı')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            AspectRatio(
              aspectRatio: 1.2,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  product.image,
                  fit: BoxFit.cover,
                  errorBuilder: (_, error, stackTrace) => const Center(
                    child: Icon(Icons.image_not_supported_outlined, size: 36),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              product.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              product.category,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey.shade700),
            ),
            const SizedBox(height: 12),
            Text(
              '${product.price.toStringAsFixed(2)} ₺',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: <Widget>[
                const Icon(Icons.star, color: Colors.amber),
                const SizedBox(width: 6),
                Text('${product.rating.rate} (${product.rating.count} oy)'),
              ],
            ),
            const SizedBox(height: 12),
            Text(product.description),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                // Pop ile ürünü geri taşıyıp ana ekranda sepete ekliyoruz.
                Navigator.pop(context, product);
              },
              icon: const Icon(Icons.add_shopping_cart),
              label: const Text('Sepete Ekle ve Geri Dön'),
            ),
          ],
        ),
      ),
    );
  }
}
