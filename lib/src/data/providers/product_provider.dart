import 'dart:convert';
import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/category_model.dart';
import '../models/product_model.dart';

class ProductProvider extends ChangeNotifier {
  List<ProductModel> _products = [];
  List<CategoryModel> _categories = [];

  List<ProductModel> get products => _products;
  List<CategoryModel> get categories => _categories;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  String _searchQuery = '';
  String? _selectedCategory;

  ProductProvider() {
    loadData();
  }

  Future<void> loadData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      developer.log('Loading product data...', name: 'ProductProvider');
      final productsJson = await rootBundle.loadString(
        'assets/data/products.json',
      );
      developer.log('Products JSON loaded: ${productsJson.substring(0, 100)}...', name: 'ProductProvider');
      final categoriesJson = await rootBundle.loadString(
        'assets/data/categories.json',
      );
      developer.log('Categories JSON loaded: ${categoriesJson.substring(0, 100)}...', name: 'ProductProvider');

      final List<dynamic> productList = jsonDecode(productsJson);
      final List<dynamic> categoryList = jsonDecode(categoriesJson);

      developer.log('Converting JSON to models...', name: 'ProductProvider');
      _products = productList.map((e) => ProductModel.fromJson(e)).toList();
      developer.log('Loaded ${_products.length} products', name: 'ProductProvider');
      _categories = categoryList.map((e) => CategoryModel.fromJson(e)).toList();
      developer.log('Loaded ${_categories.length} categories', name: 'ProductProvider');

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to load products or categories';
      _isLoading = false;
      notifyListeners();
    }
  }

  void updateSearchQuery(String query) {
    _searchQuery = query.toLowerCase();
    notifyListeners();
  }

  void selectCategory(String? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  List<ProductModel> get filteredProducts {
    List<ProductModel> filtered = _products;

    if (_selectedCategory != null && _selectedCategory!.isNotEmpty) {
      filtered = filtered
          .where((p) => p.category == _selectedCategory)
          .toList();
    }

    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (p) =>
                p.title.toLowerCase().contains(_searchQuery) ||
                p.description.toLowerCase().contains(_searchQuery),
          )
          .toList();
    }

    return filtered;
  }

  ProductModel? getProductById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }
}
