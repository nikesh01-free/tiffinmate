enum ProviderStatus { pending, approved, rejected, blocked }
enum FoodType {
  veg,
  jain,
  nonVeg,
  mixed;

  String get label {
    switch (this) {
      case FoodType.veg:
        return 'Veg';
      case FoodType.jain:
        return 'Jain';
      case FoodType.nonVeg:
        return 'Non-Veg';
      case FoodType.mixed:
        return 'Mixed';
    }
  }
}

class ProviderModel {
  final String id;
  final String userId;
  final String kitchenName;
  final String ownerName;
  final String phone;
  final String area;
  final String address;
  final FoodType foodType;
  final double lunchPrice;
  final double dinnerPrice;
  final double monthlyPrice;
  final bool deliveryAvailable;
  final List<String> deliveryAreas;
  final double rating;
  final int totalReviews;
  final ProviderStatus status;
  final bool isAcceptingTrialOrders;
  final bool isAcceptingSubscriptions;

  ProviderModel({
    required this.id,
    required this.userId,
    required this.kitchenName,
    required this.ownerName,
    required this.phone,
    required this.area,
    required this.address,
    required this.foodType,
    required this.lunchPrice,
    required this.dinnerPrice,
    required this.monthlyPrice,
    required this.deliveryAvailable,
    required this.deliveryAreas,
    required this.rating,
    required this.totalReviews,
    required this.status,
    required this.isAcceptingTrialOrders,
    required this.isAcceptingSubscriptions,
  });

  ProviderModel copyWith({
    String? kitchenName,
    String? ownerName,
    String? phone,
    String? area,
    String? address,
    FoodType? foodType,
    double? lunchPrice,
    double? dinnerPrice,
    double? monthlyPrice,
    bool? deliveryAvailable,
    List<String>? deliveryAreas,
    double? rating,
    int? totalReviews,
    ProviderStatus? status,
    bool? isAcceptingTrialOrders,
    bool? isAcceptingSubscriptions,
  }) {
    return ProviderModel(
      id: id,
      userId: userId,
      kitchenName: kitchenName ?? this.kitchenName,
      ownerName: ownerName ?? this.ownerName,
      phone: phone ?? this.phone,
      area: area ?? this.area,
      address: address ?? this.address,
      foodType: foodType ?? this.foodType,
      lunchPrice: lunchPrice ?? this.lunchPrice,
      dinnerPrice: dinnerPrice ?? this.dinnerPrice,
      monthlyPrice: monthlyPrice ?? this.monthlyPrice,
      deliveryAvailable: deliveryAvailable ?? this.deliveryAvailable,
      deliveryAreas: deliveryAreas ?? this.deliveryAreas,
      rating: rating ?? this.rating,
      totalReviews: totalReviews ?? this.totalReviews,
      status: status ?? this.status,
      isAcceptingTrialOrders: isAcceptingTrialOrders ?? this.isAcceptingTrialOrders,
      isAcceptingSubscriptions: isAcceptingSubscriptions ?? this.isAcceptingSubscriptions,
    );
  }
}
