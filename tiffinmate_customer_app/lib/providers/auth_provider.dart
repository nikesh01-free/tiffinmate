import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/customer_model.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  bool _isLoading = false;
  String? _errorMessage;
  CustomerModel? _currentProfile;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  CustomerModel? get currentProfile => _currentProfile;
  User? get currentUser => _authService.getCurrentUser();
  bool get isLoggedIn => _authService.isLoggedIn();

  /// Sign up customer and initialize profile
  Future<bool> signUpCustomer({
    required String fullName,
    required String email,
    required String password,
    required String phone,
    required String area,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      await _authService.signUpCustomer(
        fullName: fullName,
        email: email,
        password: password,
        phone: phone,
        area: area,
      );
      
      // After signup, we fetch the profile to ensure everything is set
      await checkSession();
      _setLoading(false);
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _setLoading(false);
      return false;
    }
  }

  /// Sign in and validate customer role and block status
  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      await _authService.signIn(email: email, password: password);
      
      // Fetch profile to check role and block status
      final profile = await _authService.getCurrentProfile();
      
      if (profile == null) {
        _errorMessage = 'Profile not found. Please complete your registration.';
        // Optional: sign out if profile is missing entirely
        await _authService.signOut();
        _setLoading(false);
        return false;
      }

      if (profile.role != 'customer') {
        _errorMessage = 'Unauthorized. This app is for customers only.';
        await _authService.signOut();
        _setLoading(false);
        return false;
      }

      if (profile.isBlocked) {
        _errorMessage = 'Your account has been blocked. Please contact support.';
        await _authService.signOut();
        _setLoading(false);
        return false;
      }

      _currentProfile = profile;
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _setLoading(false);
      return false;
    }
  }

  /// Sign out and clear profile
  Future<void> signOut() async {
    await _authService.signOut();
    _currentProfile = null;
    notifyListeners();
  }

  /// Check current session and fetch profile
  Future<void> checkSession() async {
    if (isLoggedIn) {
      final profile = await _authService.getCurrentProfile();
      if (profile != null) {
        // Validation check even on session restore
        if (profile.role == 'customer' && !profile.isBlocked) {
          _currentProfile = profile;
        } else {
          await signOut();
        }
      }
    } else {
      _currentProfile = null;
    }
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
