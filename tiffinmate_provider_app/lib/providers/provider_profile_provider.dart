import 'package:flutter/material.dart';
import '../models/provider_model.dart';
import '../services/provider_profile_service.dart';

class ProviderProfileProvider extends ChangeNotifier {
  final ProviderProfileService _service = ProviderProfileService();
  
  ProviderModel? _profile;
  bool _isLoading = false;
  String? _errorMessage;

  ProviderModel? get profile => _profile;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadProfile() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _profile = await _service.getProviderProfile();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateProfile(ProviderModel updatedProfile) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final success = await _service.updateProviderProfile(updatedProfile);
      if (success) {
        _profile = updatedProfile;
      }
      return success;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
