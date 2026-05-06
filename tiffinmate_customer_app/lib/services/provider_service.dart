import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/tiffin_provider_model.dart';
import '../core/mock/mock_tiffin_providers.dart';
import '../core/env/app_env.dart';

class ProviderService {
  SupabaseClient? get _client {
    if (!AppEnv.isSupabaseConfigured) return null;
    try {
      return Supabase.instance.client;
    } catch (_) {
      return null;
    }
  }

  Future<List<TiffinProviderModel>> getProviders() async {
    final client = _client;
    if (client == null) {
      return MockTiffinProviders.providers;
    }

    try {
      final response = await client
          .from('providers')
          .select()
          .eq('status', 'approved');
      return (response as List)
          .map((json) => TiffinProviderModel.fromJson(json))
          .toList();
    } catch (_) {
      return MockTiffinProviders.providers;
    }
  }

  Future<TiffinProviderModel?> getProviderById(String id) async {
    final client = _client;
    if (client == null) {
      try {
        return MockTiffinProviders.providers.firstWhere((p) => p.id == id);
      } catch (_) {
        return null;
      }
    }

    try {
      final response = await client
          .from('providers')
          .select()
          .eq('id', id)
          .single();
      return TiffinProviderModel.fromJson(response);
    } catch (_) {
      return null;
    }
  }
}
