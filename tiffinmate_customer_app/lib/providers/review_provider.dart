import 'package:flutter/material.dart';
import '../models/review_model.dart';
import '../core/mock/mock_reviews.dart';

class ReviewProvider with ChangeNotifier {
  final List<ReviewModel> _reviews = [...MockReviews.reviews];
  bool _isLoading = false;

  List<ReviewModel> get reviews => [..._reviews];
  bool get isLoading => _isLoading;

  List<ReviewModel> getReviewsByProviderId(String providerId) {
    return _reviews.where((r) => r.providerId == providerId).toList();
  }

  double getAverageRating(String providerId) {
    final provReviews = getReviewsByProviderId(providerId);
    if (provReviews.isEmpty) return 0.0;
    final total = provReviews.fold<int>(0, (sum, r) => sum + r.rating);
    return total / provReviews.length;
  }

  Future<void> addReview(ReviewModel review) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));

    _reviews.add(review);
    _isLoading = false;
    notifyListeners();
  }
}
