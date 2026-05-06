import 'package:flutter/material.dart';
import '../models/tiffin_provider_model.dart';
import '../core/mock/mock_tiffin_providers.dart';

class TiffinProviderListProvider extends ChangeNotifier {
  List<TiffinProviderModel> _allProviders = [];
  List<TiffinProviderModel> _filteredProviders = [];
  
  String? _selectedArea;
  String? _selectedFoodType;
  bool _deliveryOnly = false;
  String _searchQuery = '';
  
  bool _isLoading = false;
  String? _errorMessage;

  List<TiffinProviderModel> get allProviders => _allProviders;
  List<TiffinProviderModel> get filteredProviders => _filteredProviders;
  String? get selectedArea => _selectedArea;
  String? get selectedFoodType => _selectedFoodType;
  bool get deliveryOnly => _deliveryOnly;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  TiffinProviderListProvider() {
    loadMockProviders();
  }

  Future<void> loadMockProviders() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    _allProviders = List.from(MockTiffinProviders.providers);
    _applyFilters();
    
    _isLoading = false;
    notifyListeners();
  }

  void searchProviders(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void filterByArea(String? area) {
    _selectedArea = area;
    _applyFilters();
  }

  void filterByFoodType(String? foodType) {
    _selectedFoodType = foodType;
    _applyFilters();
  }

  void toggleDeliveryOnly(bool value) {
    _deliveryOnly = value;
    _applyFilters();
  }

  void clearFilters() {
    _selectedArea = null;
    _selectedFoodType = null;
    _deliveryOnly = false;
    _searchQuery = '';
    _applyFilters();
  }

  void _applyFilters() {
    _filteredProviders = _allProviders.where((provider) {
      final matchesSearch = _searchQuery.isEmpty ||
          provider.kitchenName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          provider.area.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          provider.foodType.toLowerCase().contains(_searchQuery.toLowerCase());
      
      final matchesArea = _selectedArea == null || provider.area == _selectedArea;
      
      final matchesFoodType = _selectedFoodType == null || provider.foodType == _selectedFoodType;
      
      final matchesDelivery = !_deliveryOnly || provider.deliveryAvailable;

      return matchesSearch && matchesArea && matchesFoodType && matchesDelivery;
    }).toList();
    
    notifyListeners();
  }

  void simulateError() {
    _isLoading = false;
    _errorMessage = 'Failed to load providers. Please try again.';
    notifyListeners();
  }

  void retry() {
    loadMockProviders();
  }
}
