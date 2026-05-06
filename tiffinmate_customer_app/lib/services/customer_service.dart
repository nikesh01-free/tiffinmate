import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/customer_model.dart';
import '../core/env/app_env.dart';

class CustomerService {
  SupabaseClient? get _client {
    if (!AppEnv.isSupabaseConfigured) return null;
    try {
      return Supabase.instance.client;
    } catch (_) {
      return null;
    }
  }

  Future<CustomerModel?> getCurrentCustomer(String id) async {
    final client = _client;
    if (client == null) {
      return CustomerModel(
        id: 'cust_01',
        fullName: 'Nikesh Prajapati',
        email: 'customer@test.com',
        phone: '9876543210',
        role: 'customer',
        area: 'Vastral',
        isBlocked: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
    }

    try {
      final response = await client
          .from('profiles')
          .select()
          .eq('id', id)
          .single();
      return CustomerModel.fromJson(response);
    } catch (_) {
      return null;
    }
  }

  Future<bool> updateCustomerProfile({
    required String id,
    required String name,
    required String phone,
    required String area,
  }) async {
    final client = _client;
    if (client == null) return true;

    try {
      await client.from('profiles').update({
        'full_name': name,
        'phone': phone,
        'area': area,
      }).eq('id', id);
      return true;
    } catch (_) {
      return false;
    }
  }
}
