import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import 'package:vibrant_ecommerce_app/src/data/models/cart_item_model.dart';
import 'package:vibrant_ecommerce_app/src/data/models/product_model.dart';
import 'package:vibrant_ecommerce_app/src/data/providers/auth_provider.dart';
import 'package:vibrant_ecommerce_app/src/data/providers/cart_provider.dart';
import 'package:vibrant_ecommerce_app/src/data/providers/product_provider.dart';

class MockAuthProvider extends Mock implements AuthProvider {}

void main() {
  group('AuthProvider', () {
    final authProvider = AuthProvider();

    test('Signup with invalid email returns false', () async {
      final result = await authProvider.signUp(
        'invalidemail',
        '123456',
        'Test User',
      );
      expect(result, isFalse);
    });

    test('Login with wrong credentials returns false', () async {
      final result = await authProvider.signIn('test@example.com', 'wrongpass');
      expect(result, isFalse);
    });
  });

  group('ProductProvider', () {
    final productProvider = ProductProvider();

    test('Load data loads products and categories', () async {
      await productProvider.loadData();
      expect(productProvider.products, isNotEmpty);
      expect(productProvider.categories, isNotEmpty);
    });

    test('Get product by id returns product or null', () async {
      await productProvider.loadData();
      final product = productProvider.products.first;
      expect(productProvider.getProductById(product.id), isNotNull);
      expect(productProvider.getProductById('nonexistent'), isNull);
    });

    test('Filtering by category works', () async {
      await productProvider.loadData();
      final category = productProvider.categories.first.name;
      productProvider.selectCategory(category);
      final filtered = productProvider.filteredProducts;
      expect(filtered.every((p) => p.category == category), isTrue);
    });
  });

  group('CartProvider', () {
    final cartProvider = CartProvider();

    test('Add item increases cart size', () async {
      final product = ProductModel(
        id: 'test1',
        title: 'Test Product',
        description: 'Test desc',
        price: 100,
        discountedPrice: 90,
        category: 'Test',
        imageUrls: [],
        rating: 4.0,
        reviewCount: 0,
        isAvailable: true,
      );
      final item = CartItemModel(
        productId: product.id,
        title: product.title,
        quantity: 1,
        selectedOptions: {},
        priceAtAddition: product.discountedPrice,
      );
      cartProvider.addItem(item);
      expect(cartProvider.items.containsKey(product.id), isTrue);
    });

    test('Update quantity changes quantity', () {
      const productId = 'test1';
      cartProvider.updateQuantity(productId, 3);
      expect(cartProvider.items[productId]?.quantity, 3);
    });

    test('Remove item removes from cart', () {
      const productId = 'test1';
      cartProvider.removeItem(productId);
      expect(cartProvider.items.containsKey(productId), isFalse);
    });
  });
}
