import '../models/product.dart';

const List<Map<String, dynamic>> sampleProductsJson = <Map<String, dynamic>>[
  <String, dynamic>{
    'id': 1,
    'title': 'Fjallraven - Foldsack No. 1 Backpack',
    'price': 109.95,
    'description': 'Günlük kullanım için dayanıklı sırt çantası.',
    'category': 'men\'s clothing',
    'image': 'https://picsum.photos/id/1005/600/600',
    'rating': <String, dynamic>{'rate': 3.9, 'count': 120},
  },
  <String, dynamic>{
    'id': 2,
    'title': 'Mens Casual Premium Slim Fit T-Shirts',
    'price': 22.3,
    'description': 'Yumuşak kumaşa sahip günlük erkek tişörtü.',
    'category': 'men\'s clothing',
    'image': 'https://picsum.photos/id/1011/600/600',
    'rating': <String, dynamic>{'rate': 4.1, 'count': 259},
  },
  <String, dynamic>{
    'id': 3,
    'title': 'Mens Cotton Jacket',
    'price': 55.99,
    'description': 'Mevsim geçişleri için rahat ve hafif ceket.',
    'category': 'men\'s clothing',
    'image': 'https://picsum.photos/id/1018/600/600',
    'rating': <String, dynamic>{'rate': 4.7, 'count': 500},
  },
  <String, dynamic>{
    'id': 4,
    'title': 'White Gold Plated Princess Ring',
    'price': 9.99,
    'description': 'Zarif tasarımlı, eğitim amaçlı örnek aksesuar.',
    'category': 'jewelery',
    'image': 'https://picsum.photos/id/1020/600/600',
    'rating': <String, dynamic>{'rate': 3.0, 'count': 400},
  },
  <String, dynamic>{
    'id': 5,
    'title': 'WD 2TB Elements Portable External Hard Drive',
    'price': 64.0,
    'description': 'Yüksek depolama ihtiyacı için taşınabilir disk.',
    'category': 'electronics',
    'image': 'https://picsum.photos/id/1044/600/600',
    'rating': <String, dynamic>{'rate': 3.3, 'count': 203},
  },
  <String, dynamic>{
    'id': 6,
    'title': 'SanDisk SSD PLUS 1TB Internal SSD',
    'price': 109.0,
    'description': 'Hızlı veri aktarımı sunan SSD depolama çözümü.',
    'category': 'electronics',
    'image': 'https://picsum.photos/id/1062/600/600',
    'rating': <String, dynamic>{'rate': 2.9, 'count': 470},
  },
];

final List<Product> sampleProducts = sampleProductsJson
    .map((Map<String, dynamic> json) => Product.fromJson(json))
    .toList(growable: false);
