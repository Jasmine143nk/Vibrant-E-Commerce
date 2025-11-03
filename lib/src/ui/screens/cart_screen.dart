import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/strings.dart';
import '../../core/utils/formatters.dart';
// removed unused model imports
import '../../data/providers/cart_provider.dart';
import '../../data/providers/product_provider.dart';
import '../widgets/cart_item_card.dart';
// removed unused widget import

import '../../app_router.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final productProvider = Provider.of<ProductProvider>(context);

    final cartItems = cartProvider.items.values.toList();

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.cart)),
      body: cartItems.isEmpty
          ? const Center(
              child: Text(
                AppStrings.emptyCart,
                style: TextStyle(color: AppColors.textSecondary),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final cartItem = cartItems[index];
                      final product = productProvider.getProductById(
                        cartItem.productId,
                      );
                      if (product == null) {
                        return const SizedBox.shrink();
                      }
                      return CartItemCard(
                        cartItem: cartItem,
                        product: product,
                        onQuantityChanged: (newQuantity) {
                          cartProvider.updateQuantity(
                            cartItem.productId,
                            newQuantity,
                          );
                        },
                        onRemove: () {
                          cartProvider.removeItem(cartItem.productId);
                        },
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        // Avoid deprecated withOpacity; use a const color with alpha instead
                        color: Color.fromRGBO(0, 0, 0, 0.1),
                        blurRadius: 8,
                        offset: Offset(0, -2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${AppStrings.total}: ${Formatters.formatCurrency(cartProvider.totalPrice)}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pushNamed(AppRouter.checkout);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 24,
                          ),
                        ),
                        child: const Text(AppStrings.checkout),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
