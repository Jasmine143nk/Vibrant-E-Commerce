import 'package:flutter/material.dart';

import '../../core/constants/colors.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/cart_item_model.dart';
import '../../data/models/product_model.dart';

class CartItemCard extends StatelessWidget {
  final CartItemModel cartItem;
  final ProductModel product;
  final ValueChanged<int>? onQuantityChanged;
  final VoidCallback? onRemove;

  const CartItemCard({
    super.key,
    required this.cartItem,
    required this.product,
    this.onQuantityChanged,
    this.onRemove,
  });

  static CartItemModel createCartItemFromProduct(ProductModel product) {
    return CartItemModel(
      productId: product.id,
      title: product.title,
      quantity: 1,
      selectedOptions: {},
      priceAtAddition: product.discountedPrice,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            SizedBox(
              width: 90,
              height: 90,
              child: product.imageUrls.isNotEmpty
                  ? Image.network(
                      product.imageUrls.first,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.broken_image, size: 48),
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return const Center(child: CircularProgressIndicator());
                      },
                    )
                  : const SizedBox.shrink(),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    Formatters.formatCurrency(cartItem.priceAtAddition),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Text('Quantity:'),
                      const SizedBox(width: 8),
                      _quantitySelector(),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: AppColors.error),
              onPressed: onRemove,
              tooltip: 'Remove item',
            ),
          ],
        ),
      ),
    );
  }

  Widget _quantitySelector() {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.remove_circle_outline),
          onPressed: () {
            if (onQuantityChanged == null) return;
            final newQuantity = cartItem.quantity - 1;
            onQuantityChanged!(newQuantity);
          },
          tooltip: 'Decrease quantity',
        ),
        Text(cartItem.quantity.toString()),
        IconButton(
          icon: const Icon(Icons.add_circle_outline),
          onPressed: () {
            if (onQuantityChanged == null) return;
            final newQuantity = cartItem.quantity + 1;
            onQuantityChanged!(newQuantity);
          },
          tooltip: 'Increase quantity',
        ),
      ],
    );
  }
}
