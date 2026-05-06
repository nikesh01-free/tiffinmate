import '../../models/review_model.dart';

class MockReviews {
  static final List<ReviewModel> reviews = [
    ReviewModel(
      id: 'rev_001',
      orderId: 'order_001',
      customerId: 'cust_001',
      providerId: '1',
      providerName: 'Mom\'s Magic Kitchen',
      rating: 5,
      comment: 'Delicious homemade food! Highly recommend.',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      updatedAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];
}
