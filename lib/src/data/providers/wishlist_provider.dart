import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WishlistProvider extends ChangeNotifier {
  static const _prefsKey = 'wishlist_items';

  final Set<String> _wishlist = {};

  WishlistProvider() {
    _loadWishlistFromPrefs();
  }

  Set<String> get wishlist => {..._wishlist};

  bool isInWishlist(String productId) {
    return _wishlist.contains(productId);
  }

  void addToWishlist(String productId) {
    _wishlist.add(productId);
    _saveWishlistToPrefs();
    notifyListeners();
  }

  void removeFromWishlist(String productId) {
    _wishlist.remove(productId);
    _saveWishlistToPrefs();
    notifyListeners();
  }

  void toggleWishlist(String productId) {
    if (_wishlist.contains(productId)) {
      removeFromWishlist(productId);
    } else {
      addToWishlist(productId);
    }
  }

  Future<void> _loadWishlistFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final wishlistString = prefs.getString(_prefsKey);
    if (wishlistString != null) {
      try {
        final List<dynamic> list = jsonDecode(wishlistString);
        _wishlist.clear();
        for (final id in list) {
          _wishlist.add(id.toString());
        }
        notifyListeners();
      } catch (_) {}
    }
  }

  Future<void> _saveWishlistToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, jsonEncode(_wishlist.toList()));
  }
}
