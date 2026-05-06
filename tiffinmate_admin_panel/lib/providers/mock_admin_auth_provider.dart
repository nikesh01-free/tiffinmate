import 'package:flutter/material.dart';
import '../models/admin_user_model.dart';
import '../core/mock/mock_admin.dart';

class MockAdminAuthProvider extends ChangeNotifier {
  AdminUserModel? _adminUser;
  bool _isLoading = false;

  AdminUserModel? get adminUser => _adminUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _adminUser != null;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    if (email == 'admin@test.com' && password == '123456') {
      _adminUser = mockAdminUser;
      _isLoading = false;
      notifyListeners();
      return true;
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  void logout() {
    _adminUser = null;
    notifyListeners();
  }
}
