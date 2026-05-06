import '../models/provider_model.dart';
import '../core/mock/mock_provider.dart';

class ProviderProfileService {
  Future<ProviderModel> getProviderProfile() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return MockProvider.provider;
  }

  Future<bool> updateProviderProfile(ProviderModel profile) async {
    await Future.delayed(const Duration(seconds: 1));
    // In mock mode, we just return success
    return true;
  }
}
