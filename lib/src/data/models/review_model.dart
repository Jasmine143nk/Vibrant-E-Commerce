class ReviewModel {
  final String reviewId;
  final String userId;
  final String productId;
  final int rating; // 1 to 5
  final String comment;
  final DateTime reviewDate;

  ReviewModel({
    required this.reviewId,
    required this.userId,
    required this.productId,
    required this.rating,
    required this.comment,
    required this.reviewDate,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) => ReviewModel(
        reviewId: json['reviewId'] as String,
        userId: json['userId'] as String,
        productId: json['productId'] as String,
        rating: json['rating'] as int,
        comment: json['comment'] as String,
        reviewDate: DateTime.parse(json['reviewDate'] as String),
      );

  Map<String, dynamic> toJson() => {
        'reviewId': reviewId,
        'userId': userId,
        'productId': productId,
        'rating': rating,
        'comment': comment,
        'reviewDate': reviewDate.toIso8601String(),
      };
}
