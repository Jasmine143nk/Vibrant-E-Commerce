import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app_router.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/strings.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/product_model.dart';
import '../../data/models/review_model.dart';
import '../../data/providers/cart_provider.dart';
import '../../data/providers/product_provider.dart';
import '../../data/providers/review_provider.dart';
import '../../data/providers/wishlist_provider.dart';
import '../widgets/cart_item_card.dart';
import '../widgets/custom_buttons.dart';
import '../widgets/error_message.dart';
import '../widgets/loading_indicator.dart';
import '../widgets/review_card.dart';

class ProductDetailsScreen extends StatefulWidget {
  final String productId;

  const ProductDetailsScreen({super.key, required this.productId});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  ProductModel? _product;
  int _currentImageIndex = 0;
  final PageController _pageController = PageController();

  void _loadProduct() {
    final productProvider = Provider.of<ProductProvider>(
      context,
      listen: false,
    );
    _product = productProvider.getProductById(widget.productId);
    if (mounted) {
      setState(() {});
    }
  }

  int _reviewRating = 5;
  final _reviewCommentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Load the product details and reviews when the screen initializes.
    _loadProduct();
    final reviewProvider = Provider.of<ReviewProvider>(context, listen: false);
    reviewProvider.fetchReviews(widget.productId);
  }

  @override
  void dispose() {
    _reviewCommentController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _onAddToCartPressed() {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    cartProvider.addItem(CartItemCard.createCartItemFromProduct(_product!));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Added to cart'),
        action: SnackBarAction(
          label: 'GO TO CART',
          onPressed: () {
            Navigator.pushNamed(context, AppRouter.cart);
          },
        ),
      ),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Added to Cart'),
        content: const Text(
          'Would you like to view your cart or continue shopping?',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
            },
            child: const Text('CONTINUE SHOPPING'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pushNamed(context, AppRouter.cart); // Navigate to cart
            },
            child: const Text('VIEW CART'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pushNamed(
                context,
                AppRouter.checkout,
              ); // Go directly to checkout
            },
            child: const Text('CHECKOUT'),
          ),
        ],
      ),
    );
  }

  void _toggleWishlist(
    ProductModel product,
    WishlistProvider wishlistProvider,
  ) {
    wishlistProvider.toggleWishlist(product.id);

    final message = wishlistProvider.isInWishlist(product.id)
        ? 'Added to wishlist'
        : 'Removed from wishlist';

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void _submitReview() async {
    final reviewProvider = Provider.of<ReviewProvider>(context, listen: false);

    final comment = _reviewCommentController.text.trim();
    if (comment.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please enter a comment')));
      return;
    }

    final review = ReviewModel(
      reviewId: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: 'anonymous',
      productId: widget.productId,
      rating: _reviewRating,
      comment: comment,
      reviewDate: DateTime.now(),
    );

    await reviewProvider.postReview(review);
    _reviewCommentController.clear();

    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Review submitted')));
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    final wishlistProvider = Provider.of<WishlistProvider>(context);
    final reviewProvider = Provider.of<ReviewProvider>(context);

    final product = productProvider.getProductById(widget.productId);
    if (product == null) {
      return Scaffold(
        appBar: AppBar(title: const Text(AppStrings.productDetails)),
        body: const Center(child: Text('Product not found')),
      );
    }

    final isInWishlist = wishlistProvider.isInWishlist(product.id);

    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImageCarousel(product),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        Formatters.formatCurrency(product.discountedPrice),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (product.discountedPrice < product.price)
                        Text(
                          Formatters.formatCurrency(product.price),
                          style: const TextStyle(
                            fontSize: 16,
                            color: AppColors.textSecondary,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      const SizedBox(width: 12),
                      _buildRatingStars(product.rating),
                      const SizedBox(width: 8),
                      Text('(${product.reviewCount})'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    AppStrings.description,
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                  const SizedBox(height: 6),
                  Text(product.description),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: CustomElevatedButton(
                          text: AppStrings.addToCart,
                          onPressed: _product?.isAvailable == true
                              ? _onAddToCartPressed
                              : null,
                        ),
                      ),
                      const SizedBox(width: 12),
                      IconButton(
                        icon: Icon(
                          isInWishlist ? Icons.favorite : Icons.favorite_border,
                          color: AppColors.secondary,
                          size: 32,
                        ),
                        onPressed: () =>
                            _toggleWishlist(product, wishlistProvider),
                        tooltip: isInWishlist
                            ? 'Remove from wishlist'
                            : 'Add to wishlist',
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _buildReviewsSection(product, reviewProvider),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageCarousel(ProductModel product) {
    return SizedBox(
      height: 300,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: product.imageUrls.length,
            onPageChanged: (index) {
              setState(() => _currentImageIndex = index);
            },
            itemBuilder: (context, index) {
              return Container(
                color: Colors.grey[200],
                child: Image.network(
                  product.imageUrls[index],
                  fit: BoxFit.contain,
                  width: double.infinity,
                  errorBuilder: (context, error, stackTrace) => const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.broken_image_rounded,
                          size: 64,
                          color: AppColors.textSecondary,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Image not available',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                : null,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              AppColors.primary,
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Loading image...',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
            },
          ),
          if (product.imageUrls.length > 1)
            Positioned(
              bottom: 8,
              child: Row(
                children: List.generate(product.imageUrls.length, (i) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: _currentImageIndex == i ? 10 : 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: _currentImageIndex == i
                          ? Colors.white
                          : Colors.white54,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  );
                }),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildRatingStars(double rating) {
    final fullStars = rating.floor();
    final halfStar = rating - fullStars >= 0.5;
    const int totalStars = 5;

    List<Widget> stars = [];
    for (int i = 0; i < fullStars; i++) {
      stars.add(const Icon(Icons.star, color: AppColors.accent, size: 20));
    }
    if (halfStar) {
      stars.add(const Icon(Icons.star_half, color: AppColors.accent, size: 20));
    }
    while (stars.length < totalStars) {
      stars.add(
        const Icon(Icons.star_border, color: AppColors.accent, size: 20),
      );
    }
    return Row(children: stars);
  }

  Widget _buildReviewsSection(
    ProductModel product,
    ReviewProvider reviewProvider,
  ) {
    final reviews = reviewProvider.getReviewsForProduct(product.id);
    final isLoading = reviewProvider.isLoading;
    final error = reviewProvider.error;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          AppStrings.reviews,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        const SizedBox(height: 12),
        if (isLoading)
          const Center(child: LoadingIndicator())
        else if (error != null)
          ErrorMessage(
            message: error,
            onRetry: () => reviewProvider.fetchReviews(product.id),
          )
        else if (reviews.isEmpty)
          const Text('No reviews yet. Be the first to review!')
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: reviews.length,
            separatorBuilder: (context, index) => const Divider(),
            itemBuilder: (context, index) {
              final review = reviews[index];
              return ReviewCard(review: review);
            },
          ),
        const SizedBox(height: 24),
        const Text(
          'Write a Review',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        const SizedBox(height: 12),
        Row(
          children: List.generate(
            5,
            (index) => IconButton(
              icon: Icon(
                index < _reviewRating ? Icons.star : Icons.star_border,
                color: AppColors.accent,
              ),
              onPressed: () {
                setState(() {
                  _reviewRating = index + 1;
                });
              },
            ),
          ),
        ),
        TextField(
          controller: _reviewCommentController,
          maxLines: 3,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: 'Write your review here',
          ),
        ),
        const SizedBox(height: 12),
        CustomElevatedButton(text: 'Submit Review', onPressed: _submitReview),
      ],
    );
  }
}
