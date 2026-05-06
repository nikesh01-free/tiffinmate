import '../models/provider_model.dart';
import '../core/constants/app_constants.dart';
import '../core/mock/mock_provider.dart';

class MockProviderAuthService {
  Future<ProviderModel?> signIn(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    
    if (email == AppConstants.demoProviderEmail && password == AppConstants.demoProviderPassword) {
      return MockProvider.provider;
    }
    return null;
  }

  Future<void> signOut() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  Future<ProviderModel?> getCurrentProvider() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return MockProvider.provider;
  }
}
