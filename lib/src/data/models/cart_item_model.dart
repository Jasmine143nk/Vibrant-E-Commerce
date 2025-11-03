class CartItemModel {
  final String productId;
  final String title;
  final int quantity;
  final Map<String, String> selectedOptions;
  final double priceAtAddition;

  double get price => priceAtAddition;

  CartItemModel({
    required this.productId,
    required this.title,
    required this.quantity,
    required this.selectedOptions,
    required this.priceAtAddition,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) => CartItemModel(
    productId: json['productId'] as String,
    title: json['title'] as String,
    quantity: json['quantity'] as int,
    selectedOptions: Map<String, String>.from(json['selectedOptions'] as Map),
    priceAtAddition: (json['priceAtAddition'] as num).toDouble(),
  );

  Map<String, dynamic> toJson() => {
    'productId': productId,
    'title': title,
    'quantity': quantity,
    'selectedOptions': selectedOptions,
    'priceAtAddition': priceAtAddition,
  };

  CartItemModel copyWith({
    String? productId,
    String? title,
    int? quantity,
    Map<String, String>? selectedOptions,
    double? priceAtAddition,
  }) {
    return CartItemModel(
      productId: productId ?? this.productId,
      title: title ?? this.title,
      quantity: quantity ?? this.quantity,
      selectedOptions: selectedOptions ?? this.selectedOptions,
      priceAtAddition: priceAtAddition ?? this.priceAtAddition,
    );
  }
}
