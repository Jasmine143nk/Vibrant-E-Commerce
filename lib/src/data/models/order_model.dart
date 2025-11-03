import 'cart_item_model.dart';

enum OrderStatus { pending, shipped, delivered, cancelled }

class OrderModel {
  final String orderId;
  final String userId;
  final List<CartItemModel> items;
  final double totalAmount;
  final String status;
  final DateTime orderDate;
  final DateTime? deliveryDate;

  double get total => totalAmount;

  OrderModel({
    required this.orderId,
    required this.userId,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.orderDate,
    this.deliveryDate,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) => OrderModel(
    orderId: json['orderId'] as String,
    userId: json['userId'] as String,
    items: (json['items'] as List)
        .map((e) => CartItemModel.fromJson(e as Map<String, dynamic>))
        .toList(),
    totalAmount: (json['totalAmount'] as num).toDouble(),
    status: json['status'] as String? ?? 'Pending',
    orderDate: DateTime.parse(json['orderDate'] as String),
    deliveryDate: json['deliveryDate'] != null
        ? DateTime.parse(json['deliveryDate'] as String)
        : null,
  );

  Map<String, dynamic> toJson() => {
    'orderId': orderId,
    'userId': userId,
    'items': items.map((e) => e.toJson()).toList(),
    'totalAmount': totalAmount,
    'status': status,
    'orderDate': orderDate.toIso8601String(),
    'deliveryDate': deliveryDate?.toIso8601String(),
  };
}
