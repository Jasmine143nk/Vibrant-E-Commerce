import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/cart_item_model.dart';
import '../models/order_model.dart';

class OrderProvider extends ChangeNotifier {
  static const _orderPrefsKey = 'orders';

  final List<OrderModel> _orders = [];

  List<OrderModel> get orders => List.unmodifiable(_orders);

  bool _isPlacingOrder = false;
  bool get isPlacingOrder => _isPlacingOrder;

  String? _error;
  String? get error => _error;

  OrderProvider() {
    _loadOrdersFromPrefs();
  }

  Future<void> placeOrder({
    required String userId,
    required List<CartItemModel> items,
    required double totalAmount,
  }) async {
    _isPlacingOrder = true;
    _error = null;
    notifyListeners();

    try {
      // Mock delay for placing order
      await Future.delayed(const Duration(seconds: 2));

      final newOrder = OrderModel(
        orderId: DateTime.now().millisecondsSinceEpoch.toString(),
        userId: userId,
        items: items,
        totalAmount: totalAmount,
        status: 'Pending',
        orderDate: DateTime.now(),
        deliveryDate: null,
      );

      _orders.insert(0, newOrder);
      await _saveOrdersToPrefs();

      _isPlacingOrder = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to place order';
      _isPlacingOrder = false;
      notifyListeners();
    }
  }

  Future<void> _loadOrdersFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final ordersString = prefs.getString(_orderPrefsKey);
    if (ordersString != null) {
      try {
        final List<dynamic> list = jsonDecode(ordersString);
        _orders.clear();
        for (final jsonOrder in list) {
          _orders.add(OrderModel.fromJson(jsonOrder));
        }
        notifyListeners();
      } catch (_) {}
    }
  }

  Future<void> _saveOrdersToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final list = _orders.map((e) => e.toJson()).toList();
    await prefs.setString(_orderPrefsKey, jsonEncode(list));
  }
}
