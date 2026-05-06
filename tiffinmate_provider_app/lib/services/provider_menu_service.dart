import '../models/provider_menu_model.dart';
import '../core/mock/mock_provider_menu.dart';

class ProviderMenuService {
  Future<List<ProviderMenuModel>> getTodayMenu() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return [MockProviderMenu.menu];
  }

  Future<bool> updateTodayMenu(ProviderMenuModel menu) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }
}
