import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/cart_item_model.dart';

class CartProvider extends ChangeNotifier {
  static const _cartPrefsKey = 'cart_items';

  final Map<String, CartItemModel> _items = {};

  CartProvider() {
    _loadCartFromPrefs();
  }

  Map<String, CartItemModel> get items => {..._items};

  int get itemCount => _items.length;

  double get totalPrice {
    double total = 0;
    for (final item in _items.values) {
      total += item.priceAtAddition * item.quantity;
    }
    return total;
  }

  void addItem(CartItemModel item) {
    if (_items.containsKey(item.productId)) {
      // Increase quantity
      final existing = _items[item.productId]!;
      _items[item.productId] = existing.copyWith(
        quantity: existing.quantity + item.quantity,
      );
    } else {
      _items[item.productId] = item;
    }
    _saveCartToPrefs();
    notifyListeners();
  }

  void removeItem(String productId) {
    _items.remove(productId);
    _saveCartToPrefs();
    notifyListeners();
  }

  void updateQuantity(String productId, int quantity) {
    if (!_items.containsKey(productId)) return;
    if (quantity <= 0) {
      removeItem(productId);
    } else {
      final existing = _items[productId]!;
      _items[productId] = existing.copyWith(quantity: quantity);
      _saveCartToPrefs();
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    _saveCartToPrefs();
    notifyListeners();
  }

  Future<void> _loadCartFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final cartString = prefs.getString(_cartPrefsKey);
    if (cartString != null) {
      try {
        final List<dynamic> cartJson = jsonDecode(cartString);
        _items.clear();
        for (final itemJson in cartJson) {
          final item = CartItemModel.fromJson(itemJson);
          _items[item.productId] = item;
        }
        notifyListeners();
      } catch (_) {
        // Ignore corrupted data
      }
    }
  }

  Future<void> _saveCartToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final cartList = _items.values.map((e) => e.toJson()).toList();
    await prefs.setString(_cartPrefsKey, jsonEncode(cartList));
  }
}
