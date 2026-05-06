import 'package:flutter/material.dart';
import '../models/customer_model.dart';
import '../core/mock/mock_users.dart';

import '../core/constants/app_constants.dart';

class MockAuthProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool _isLoggedIn = false;
  CustomerModel? _currentUser;
  String? _errorMessage;
  
  bool _rememberMe = false;
  bool _isOfflineMode = false;
  bool _isServerErrorMode = false;
  bool _showPassword = false;

  bool get isLoading => _isLoading;
  bool get isLoggedIn => _isLoggedIn;
  CustomerModel? get currentUser => _currentUser;
  String? get errorMessage => _errorMessage;
  bool get rememberMe => _rememberMe;
  bool get isOfflineMode => _isOfflineMode;
  bool get isServerErrorMode => _isServerErrorMode;
  bool get showPassword => _showPassword;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    if (_isOfflineMode) {
      _errorMessage = 'No internet connection. Please check your connection and try again.';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    if (_isServerErrorMode) {
      _errorMessage = 'Something went wrong. Please try again later.';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    // Success logic
    if (email == AppConstants.demoCustomerEmail && password == AppConstants.demoCustomerPassword) {
      _currentUser = MockUsers.demoCustomer;
      _isLoggedIn = true;
      _isLoading = false;
      notifyListeners();
      return true;
    }

    // Blocked logic
    if (email == AppConstants.blockedCustomerEmail && password == AppConstants.demoCustomerPassword) {
      _errorMessage = 'Your account has been blocked. Please contact support.';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    // Wrong role logic
    if (email == AppConstants.providerDemoEmail && password == AppConstants.demoCustomerPassword) {
      _errorMessage = 'This app is only for customers. Please use the provider app.';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    // Default invalid
    _errorMessage = 'Invalid email or password.';
    _isLoading = false;
    notifyListeners();
    return false;
  }

  void logout() {
    _isLoggedIn = false;
    _currentUser = null;
    _errorMessage = null;
    notifyListeners();
  }

  Future<bool> updateProfile({
    required String fullName,
    required String phone,
    required String area,
  }) async {
    _isLoading = true;
    notifyListeners();

    // Simulate delay
    await Future.delayed(const Duration(milliseconds: 500));

    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        fullName: fullName,
        phone: phone,
        area: area,
        updatedAt: DateTime.now(),
      );
    }

    _isLoading = false;
    notifyListeners();
    return true;
  }

  void toggleRememberMe() {
    _rememberMe = !_rememberMe;
    notifyListeners();
  }

  void togglePasswordVisibility() {
    _showPassword = !_showPassword;
    notifyListeners();
  }

  void toggleOfflineMode() {
    _isOfflineMode = !_isOfflineMode;
    notifyListeners();
  }

  void toggleServerErrorMode() {
    _isServerErrorMode = !_isServerErrorMode;
    notifyListeners();
  }

  void clearError() {
    if (_errorMessage != null) {
      _errorMessage = null;
      notifyListeners();
    }
  }

  Future<void> checkMockSession() async {
    // In a real app with remember me, we would check shared preferences here
    // For this mock, we just wait a bit
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
