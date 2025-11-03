import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/strings.dart';
import '../../data/models/cart_item_model.dart';
import '../../data/models/product_model.dart';
import '../../data/providers/cart_provider.dart';
import '../../data/providers/product_provider.dart';
import '../../data/providers/wishlist_provider.dart';
import '../widgets/product_card.dart';

import '../../app_router.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlistProvider = Provider.of<WishlistProvider>(context);
    final productProvider = Provider.of<ProductProvider>(context);

    final wishlistIds = wishlistProvider.wishlist.toList();
    final wishlistProducts = wishlistIds
        .map((id) => productProvider.getProductById(id))
        .whereType<ProductModel>()
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.wishlist)),
      body: wishlistProducts.isEmpty
          ? const Center(
              child: Text(
                AppStrings.emptyWishlist,
                style: TextStyle(color: AppColors.textSecondary),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: wishlistProducts.length,
              separatorBuilder: (context, index) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final product = wishlistProducts[index];
                return ProductCard(
                  product: product,
                  onTap: () {
                    Navigator.of(context).pushNamed(
                      AppRouter.productDetails,
                      arguments: {'productId': product.id},
                    );
                  },
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.shopping_cart),
                        onPressed: () {
                          final cartProvider = Provider.of<CartProvider>(
                            context,
                            listen: false,
                          );
                          cartProvider.addItem(
                            CartItemModel(
                              productId: product.id,
                              title: product.title,
                              quantity: 1,
                              priceAtAddition: product.discountedPrice,
                              selectedOptions: {},
                            ),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Added to cart'),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          wishlistProvider.removeFromWishlist(product.id);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Removed from wishlist'),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
