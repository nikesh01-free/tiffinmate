import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../core/mock/mock_provider.dart';
import '../models/provider_model.dart';

class MockProviderAuthProvider extends ChangeNotifier {
  ProviderModel? _currentProvider;
  bool _isLoading = false;

  ProviderModel? get currentProvider => _currentProvider;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentProvider != null;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    if (email == AppConstants.demoProviderEmail && password == AppConstants.demoProviderPassword) {
      _currentProvider = MockProvider.provider;
      _isLoading = false;
      notifyListeners();
      return true;
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  void logout() {
    _currentProvider = null;
    notifyListeners();
  }

  void updateProvider(ProviderModel updatedProvider) {
    _currentProvider = updatedProvider;
    notifyListeners();
  }
}
