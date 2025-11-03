class ProductModel {
  final String id;
  final String title;
  final String description;
  final double price;
  final double discountedPrice;
  final String category;
  final List<String> imageUrls;
  final double rating;
  final int reviewCount;
  final bool isAvailable;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.discountedPrice,
    required this.category,
    required this.imageUrls,
    required this.rating,
    required this.reviewCount,
    required this.isAvailable,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String,
        price: (json['price'] as num).toDouble(),
        discountedPrice: (json['discountedPrice'] as num).toDouble(),
        category: json['category'] as String,
        imageUrls: List<String>.from(json['imageUrls'] as List),
        rating: (json['rating'] as num).toDouble(),
        reviewCount: json['reviewCount'] as int,
        isAvailable: json['isAvailable'] as bool,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'price': price,
        'discountedPrice': discountedPrice,
        'category': category,
        'imageUrls': imageUrls,
        'rating': rating,
        'reviewCount': reviewCount,
        'isAvailable': isAvailable,
      };
}
