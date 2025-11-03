import 'package:flutter/material.dart';

import '../models/review_model.dart';

class ReviewProvider extends ChangeNotifier {
  final Map<String, List<ReviewModel>> _reviewsByProduct = {};

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  List<ReviewModel> getReviewsForProduct(String productId) {
    return _reviewsByProduct[productId] ?? [];
  }

  double getAverageRating(String productId) {
    final reviews = _reviewsByProduct[productId];
    if (reviews == null || reviews.isEmpty) return 0.0;
    final total = reviews.fold<int>(
      0,
      (prev, element) => prev + element.rating,
    );
    return total / reviews.length;
  }

  Future<void> fetchReviews(String productId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Mock fetching reviews with delay and static data
      await Future.delayed(const Duration(seconds: 1));

      // If reviews already exist for this product, do nothing
      if (_reviewsByProduct.containsKey(productId)) {
        _isLoading = false;
        notifyListeners();
        return;
      }

      // Mock reviews data
      final mockReviews = [
        ReviewModel(
          reviewId: 'r1',
          userId: 'u1',
          productId: productId,
          rating: 4,
          comment: 'Great product, good value for money.',
          reviewDate: DateTime.now().subtract(const Duration(days: 2)),
        ),
        ReviewModel(
          reviewId: 'r2',
          userId: 'u2',
          productId: productId,
          rating: 5,
          comment: 'Exceeded my expectations!',
          reviewDate: DateTime.now().subtract(const Duration(days: 5)),
        ),
      ];

      _reviewsByProduct[productId] = mockReviews;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to fetch reviews';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> postReview(ReviewModel review) async {
    final productReviews = _reviewsByProduct[review.productId] ?? [];
    productReviews.insert(0, review);
    _reviewsByProduct[review.productId] = productReviews;
    notifyListeners();

    // Simulate delay/mock persistence
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
