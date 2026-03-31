class Rating {
  final double rate;
  final int count;

  Rating({required this.rate, required this.count});

  factory Rating.fromJson(Map<String, dynamic> json) {
    final rateValue = json['rate'] ?? 0.0;
    final countValue = json['count'] ?? 0;

    return Rating(
      rate:
          (rateValue is num
                  ? rateValue
                  : double.tryParse(rateValue.toString()) ?? 0.0)
              .toDouble(),
      count:
          (countValue is num
                  ? countValue
                  : int.tryParse(countValue.toString()) ?? 0)
              .toInt(),
    );
  }

  Map<String, dynamic> toJson() => {'rate': rate, 'count': count};
}

class Products {
  final int id;
  final String title;
  final double price;
  final String category;
  final String image;
  final Rating rating;

  Products({
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.image,
    required this.rating,
  });

  bool get isExpensive => price > 50;

  String getShortTitle() =>
      title.length <= 35 ? title : '${title.substring(0, 35)}...';

  factory Products.fromJson(Map<String, dynamic> json) => Products(
    id: (json['id'] is num
        ? (json['id'] as num).toInt()
        : int.tryParse(json['id']?.toString() ?? '') ?? 0),
    title: json['title']?.toString() ?? '',
    price: (json['price'] is num
        ? (json['price'] as num).toDouble()
        : double.tryParse(json['price']?.toString() ?? '') ?? 0.0),
    category: json['category']?.toString() ?? '',
    image: json['image']?.toString() ?? '',
    rating: json['rating'] is Map<String, dynamic>
        ? Rating.fromJson(json['rating'] as Map<String, dynamic>)
        : Rating(rate: 0.0, count: 0),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'price': price,
    'category': category,
    'image': image,
    'rating': rating.toJson(),
  };
}
