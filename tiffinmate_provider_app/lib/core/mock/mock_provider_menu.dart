import '../../models/provider_menu_model.dart';

class MockProviderMenu {
  static final ProviderMenuModel menu = ProviderMenuModel(
    providerId: 'provider_001',
    lunchMenu: 'Roti, Dal, Rice, Mix Veg Sabji, Salad',
    dinnerMenu: 'Bhakri, Khichdi, Kadhi, Ringan Bhartha',
    specialItem: 'Gulab Jamun',
    updatedAt: DateTime.now(),
  );
}
