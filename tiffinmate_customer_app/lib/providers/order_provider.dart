import 'package:flutter/material.dart';
import '../models/order_model.dart';
import '../models/review_model.dart';
import '../core/mock/mock_orders.dart';
import '../core/mock/mock_reviews.dart';

class OrderProvider with ChangeNotifier {
  final List<OrderModel> _orders = [...MockOrders.orders];
  final List<ReviewModel> _reviews = [...MockReviews.reviews];
  bool _isLoading = false;
  String? _errorMessage;

  List<OrderModel> get orders => [..._orders].reversed.toList();
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  OrderModel? getOrderById(String orderId) {
    try {
      return _orders.firstWhere((o) => o.id == orderId);
    } catch (_) {
      return null;
    }
  }

  Future<bool> cancelPendingOrder(String orderId) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 800));

    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1 && _orders[index].status == OrderStatus.pending) {
      _orders[index] = _orders[index].copyWith(
        status: OrderStatus.cancelled,
        updatedAt: DateTime.now(),
      );
      _isLoading = false;
      notifyListeners();
      return true;
    }

    _errorMessage = 'This request cannot be cancelled now.';
    _isLoading = false;
    notifyListeners();
    return false;
  }

  bool hasReviewForOrder(String orderId) {
    return _reviews.any((r) => r.orderId == orderId);
  }

  ReviewModel? getReviewByOrderId(String orderId) {
    try {
      return _reviews.firstWhere((r) => r.orderId == orderId);
    } catch (_) {
      return null;
    }
  }

  Future<bool> submitReview({
    required String orderId,
    required String customerId,
    required int rating,
    String? comment,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    final order = getOrderById(orderId);
    if (order == null || order.status != OrderStatus.completed) {
      _errorMessage = 'You can review after completed order.';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    if (hasReviewForOrder(orderId)) {
      _errorMessage = 'You have already reviewed this order.';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    final newReview = ReviewModel(
      id: 'rev_00${_reviews.length + 1}',
      orderId: orderId,
      customerId: customerId,
      providerId: order.providerId,
      providerName: order.providerName,
      rating: rating,
      comment: comment,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    _reviews.add(newReview);
    _isLoading = false;
    notifyListeners();
    return true;
  }

  Future<bool> submitTrialOrder({
    required String customerId,
    required String providerId,
    required String providerName,
    required String mealType,
    required DateTime orderDate,
    required String address,
    required String phone,
    String? notes,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    final hasPendingTrial = _orders.any((o) => 
      o.providerId == providerId && 
      o.orderType == OrderType.trial && 
      o.status == OrderStatus.pending
    );

    if (hasPendingTrial) {
      _errorMessage = 'You already have a pending trial request with this provider.';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    final newOrder = OrderModel(
      id: 'order_00${_orders.length + 1}',
      customerId: customerId,
      providerId: providerId,
      providerName: providerName,
      orderType: OrderType.trial,
      mealType: mealType,
      orderDate: orderDate,
      address: address,
      phone: phone,
      notes: notes,
      status: OrderStatus.pending,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    _orders.add(newOrder);
    _isLoading = false;
    notifyListeners();
    return true;
  }

  Future<bool> submitSubscriptionRequest({
    required String customerId,
    required String providerId,
    required String providerName,
    required String mealType,
    required DateTime startDate,
    required String address,
    required String phone,
    String? notes,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    final hasPendingSub = _orders.any((o) => 
      o.providerId == providerId && 
      o.orderType == OrderType.subscription && 
      o.status == OrderStatus.pending
    );

    if (hasPendingSub) {
      _errorMessage = 'You already have a pending subscription request with this provider.';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    final newOrder = OrderModel(
      id: 'order_00${_orders.length + 1}',
      customerId: customerId,
      providerId: providerId,
      providerName: providerName,
      orderType: OrderType.subscription,
      mealType: mealType,
      orderDate: startDate,
      address: address,
      phone: phone,
      notes: notes,
      status: OrderStatus.pending,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    _orders.add(newOrder);
    _isLoading = false;
    notifyListeners();
    return true;
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
