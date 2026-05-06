import '../models/provider_order_model.dart';
import '../core/mock/mock_provider_orders.dart';

class ProviderOrderService {
  Future<List<ProviderOrderModel>> getProviderOrders() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return MockProviderOrders.orders;
  }

  Future<bool> updateOrderStatus(String orderId, OrderStatus status, {String? rejectionReason}) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }
}
