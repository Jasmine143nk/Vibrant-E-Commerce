import 'package:flutter/material.dart';

import '../../core/constants/colors.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/review_model.dart';

class ReviewCard extends StatelessWidget {
  final ReviewModel review;

  const ReviewCard({super.key, required this.review});

  @override
  Widget build(BuildContext context) {
    final initials = _getInitials(review.userId);

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: AppColors.primary,
        child: Text(
          initials,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      title: Row(
        children: [
          _buildRatingStars(review.rating),
          const SizedBox(width: 8),
          Text(
            Formatters.formatDate(review.reviewDate),
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
      subtitle: Text(review.comment),
    );
  }

  Widget _buildRatingStars(int rating) {
    const int totalStars = 5;
    List<Widget> stars = [];
    for (int i = 0; i < rating; i++) {
      stars.add(const Icon(Icons.star, color: AppColors.accent, size: 14));
    }
    while (stars.length < totalStars) {
      stars.add(
        const Icon(Icons.star_border, color: AppColors.accent, size: 14),
      );
    }
    return Row(children: stars);
  }

  String _getInitials(String userId) {
    if (userId.isEmpty) return '';
    return userId.substring(0, 2).toUpperCase();
  }
}
