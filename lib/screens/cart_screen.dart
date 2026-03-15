import 'package:flutter/material.dart';

import '../models/product.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key, required this.cartItems});

  static const String routeName = '/cart';

  final List<Product> cartItems;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sepetim')),
      body: cartItems.isEmpty
          ? const Center(
              child: Text(
                'Sepetiniz boş.\nListeden ürün ekleyebilirsiniz.',
                textAlign: TextAlign.center,
              ),
            )
          : Column(
              children: <Widget>[
                Expanded(
                  child: ListView.separated(
                    itemCount: cartItems.length,
                    separatorBuilder: (_, index) => const Divider(height: 1),
                    itemBuilder: (BuildContext context, int index) {
                      final Product item = cartItems[index];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.grey.shade200,
                          child: Text('${index + 1}'),
                        ),
                        title: Text(
                          item.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(item.category),
                        trailing: Text('${item.price.toStringAsFixed(2)} ₺'),
                      );
                    },
                  ),
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  color: Colors.white,
                  child: Text(
                    'Toplam ürün adedi: ${cartItems.length}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
    );
  }
}
