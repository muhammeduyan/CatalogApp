import 'package:flutter_test/flutter_test.dart';
import 'package:mini_catalog_app/models/product.dart';

void main() {
  test('Product fromJson/toJson çalışır', () {
    final Map<String, dynamic> source = <String, dynamic>{
      'id': 7,
      'title': 'Örnek Ürün',
      'price': 19.99,
      'description': 'Açıklama',
      'category': 'electronics',
      'image': 'https://example.com/image.png',
      'rating': <String, dynamic>{'rate': 4.5, 'count': 12},
    };

    final Product product = Product.fromJson(source);
    final Map<String, dynamic> output = product.toJson();

    expect(product.id, 7);
    expect(product.title, 'Örnek Ürün');
    expect(product.price, 19.99);
    expect(product.rating.rate, 4.5);
    expect(output['category'], 'electronics');
    expect(output['rating']['count'], 12);
  });
}
