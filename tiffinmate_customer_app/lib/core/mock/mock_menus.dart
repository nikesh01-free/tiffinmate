import '../../models/menu_model.dart';

class MockMenus {
  static final List<MenuModel> menus = [
    MenuModel(
      id: 'm1',
      providerId: '1',
      menuDate: DateTime.now(),
      lunchMenu: 'Paneer Butter Masala, Butter Roti, Jeera Rice, Dal Fry, Salad',
      dinnerMenu: 'Aloo Gobi, Roti, Plain Rice, Mix Dal, Pickle',
      specialItem: 'Gulab Jamun (Lunch Only)',
    ),
    MenuModel(
      id: 'm2',
      providerId: '2',
      menuDate: DateTime.now(),
      lunchMenu: 'Jain Sev Tameta, Bajra No Rotlo, Khichdi, Kadhi',
      dinnerMenu: 'Jain Bhindi Masala, Phulka Roti, Dal, Chaas',
      specialItem: 'Sukhadia Ladu',
    ),
    MenuModel(
      id: 'm3',
      providerId: '3',
      menuDate: DateTime.now(),
      lunchMenu: 'Chicken Curry, Rumali Roti, Chicken Biryani, Raita',
      dinnerMenu: 'Egg Masala, Paratha, Steamed Rice, Dal',
      specialItem: 'Chicken Lollipop',
    ),
    MenuModel(
      id: 'm4',
      providerId: '4',
      menuDate: DateTime.now(),
      lunchMenu: 'Steamed Broccoli, Brown Rice, Dal, Sprouts Salad',
      dinnerMenu: 'Soya Chunks Curry, Multigrain Roti, Cucumber Salad',
    ),
    // Provider 5, 6, 7, 8 will have "Menu not updated" state in the UI if not added here
  ];

  static MenuModel? getMenuByProviderId(String providerId) {
    try {
      return menus.firstWhere((m) => m.providerId == providerId);
    } catch (e) {
      return null;
    }
  }
}
