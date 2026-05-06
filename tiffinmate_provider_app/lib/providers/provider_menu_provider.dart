import 'package:flutter/material.dart';
import '../core/mock/mock_provider_menu.dart';
import '../models/provider_menu_model.dart';

class ProviderMenuProvider extends ChangeNotifier {
  ProviderMenuModel _menu = MockProviderMenu.menu;
  bool _isLoading = false;

  ProviderMenuModel get menu => _menu;
  bool get isLoading => _isLoading;

  Future<void> updateMenu(ProviderMenuModel updatedMenu) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    _menu = updatedMenu;
    
    _isLoading = false;
    notifyListeners();
  }
}
