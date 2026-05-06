import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/menu_model.dart';
import '../core/mock/mock_menus.dart';
import '../core/env/app_env.dart';

class MenuService {
  SupabaseClient? get _client {
    if (!AppEnv.isSupabaseConfigured) return null;
    try {
      return Supabase.instance.client;
    } catch (_) {
      return null;
    }
  }

  Future<MenuModel?> getMenuByProviderId(String providerId) async {
    final client = _client;
    if (client == null) {
      return MockMenus.getMenuByProviderId(providerId);
    }

    try {
      final response = await client
          .from('menus')
          .select()
          .eq('provider_id', providerId)
          .single();
      return MenuModel.fromJson(response);
    } catch (_) {
      return MockMenus.getMenuByProviderId(providerId);
    }
  }
}
