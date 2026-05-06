import 'package:flutter/material.dart';
import '../core/mock/mock_provider_orders.dart';
import '../models/provider_order_model.dart';

class ProviderOrderProvider extends ChangeNotifier {
  final List<ProviderOrderModel> _orders = List.from(MockProviderOrders.orders);
  bool _isLoading = false;

  List<ProviderOrderModel> get orders => _orders;
  bool get isLoading => _isLoading;

  int get pendingCount => _orders.where((o) => o.status == OrderStatus.pending).length;
  int get acceptedCount => _orders.where((o) => o.status == OrderStatus.accepted).length;
  int get deliveredCount => _orders.where((o) => o.status == OrderStatus.delivered).length;

  List<ProviderOrderModel> getOrdersByStatus(OrderStatus? status) {
    if (status == null) return _orders;
    return _orders.where((o) => o.status == status).toList();
  }

  Future<void> updateOrderStatus(String orderId, OrderStatus status, {String? rejectionReason}) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _orders[index] = _orders[index].copyWith(
        status: status,
        rejectionReason: rejectionReason,
      );
    }

    _isLoading = false;
    notifyListeners();
  }

  ProviderOrderModel? getOrderById(String id) {
    try {
      return _orders.firstWhere((o) => o.id == id);
    } catch (_) {
      return null;
    }
  }
}
