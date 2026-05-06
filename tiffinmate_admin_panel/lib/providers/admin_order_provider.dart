import 'package:flutter/material.dart';
import '../models/admin_order_model.dart';
import '../core/mock/mock_admin_orders.dart';

class AdminOrderProvider extends ChangeNotifier {
  final List<AdminOrderModel> _orders = [...mockAdminOrders];

  List<AdminOrderModel> get orders => _orders;

  List<AdminOrderModel> getRecentOrders({int limit = 5}) {
    final sorted = [..._orders]..sort((a, b) => b.date.compareTo(a.date));
    return sorted.take(limit).toList();
  }
}
