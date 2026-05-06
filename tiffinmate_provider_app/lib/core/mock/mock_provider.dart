import '../../models/provider_model.dart';

class MockProvider {
  static final ProviderModel provider = ProviderModel(
    id: 'provider_001',
    userId: 'user_provider_001',
    kitchenName: 'Shreeji Tiffin Service',
    ownerName: 'Meena Shah',
    phone: '9876543210',
    area: 'Nikol',
    address: '12, Shreeji Society, Nikol, Ahmedabad',
    foodType: FoodType.veg,
    lunchPrice: 70,
    dinnerPrice: 80,
    monthlyPrice: 2200,
    deliveryAvailable: true,
    deliveryAreas: ['Nikol', 'Naroda', 'Vastral'],
    rating: 4.5,
    totalReviews: 12,
    status: ProviderStatus.approved,
    isAcceptingTrialOrders: true,
    isAcceptingSubscriptions: true,
  );
}
