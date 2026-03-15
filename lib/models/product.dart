class Product {
  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });

  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final Rating rating;

  factory Product.fromJson(Map<String, dynamic> json) {
    final Object? ratingJson = json['rating'];
    return Product(
      id: _toInt(json['id']),
      title: json['title'] as String? ?? 'Bilinmeyen Ürün',
      price: _toDouble(json['price']),
      description: json['description'] as String? ?? 'Açıklama bulunamadı.',
      category: json['category'] as String? ?? 'Diğer',
      image: json['image'] as String? ?? '',
      rating: ratingJson is Map<String, dynamic>
          ? Rating.fromJson(ratingJson)
          : const Rating(rate: 0, count: 0),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'category': category,
      'image': image,
      'rating': rating.toJson(),
    };
  }

  static int _toInt(Object? value) {
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.toInt();
    }
    return 0;
  }

  static double _toDouble(Object? value) {
    if (value is num) {
      return value.toDouble();
    }
    return 0;
  }
}

class Rating {
  const Rating({required this.rate, required this.count});

  final double rate;
  final int count;

  factory Rating.fromJson(Map<String, dynamic> json) {
    final Object? rateValue = json['rate'];
    final Object? countValue = json['count'];
    return Rating(
      rate: rateValue is num ? rateValue.toDouble() : 0,
      count: countValue is num ? countValue.toInt() : 0,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'rate': rate, 'count': count};
  }
}
