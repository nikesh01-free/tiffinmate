import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/order_model.dart';
import '../core/mock/mock_orders.dart';
import '../core/env/app_env.dart';

class OrderService {
  SupabaseClient? get _client {
    if (!AppEnv.isSupabaseConfigured) return null;
    try {
      return Supabase.instance.client;
    } catch (_) {
      return null;
    }
  }

  Future<List<OrderModel>> getOrders(String customerId) async {
    final client = _client;
    if (client == null) {
      return MockOrders.orders;
    }

    try {
      final response = await client
          .from('orders')
          .select()
          .eq('customer_id', customerId);
      return (response as List)
          .map((json) => OrderModel.fromJson(json))
          .toList();
    } catch (_) {
      return MockOrders.orders;
    }
  }

  Future<OrderModel?> getOrderById(String orderId) async {
    final client = _client;
    if (client == null) {
      try {
        return MockOrders.orders.firstWhere((o) => o.id == orderId);
      } catch (_) {
        return null;
      }
    }

    try {
      final response = await client
          .from('orders')
          .select()
          .eq('id', orderId)
          .single();
      return OrderModel.fromJson(response);
    } catch (_) {
      return null;
    }
  }
}
