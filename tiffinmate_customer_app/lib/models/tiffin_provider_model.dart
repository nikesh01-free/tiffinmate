class TiffinProviderModel {
  final String id;
  final String kitchenName;
  final String ownerName;
  final String phone;
  final String area;
  final String address;
  final String foodType; // veg, jain, non_veg, mixed
  final double lunchPrice;
  final double dinnerPrice;
  final double monthlyPrice;
  final bool deliveryAvailable;
  final List<String> deliveryAreas;
  final double rating;
  final int totalReviews;
  final String status; // active, inactive
  final String profileImageUrl;
  final bool isAcceptingTrialOrders;
  final bool isAcceptingSubscriptions;

  TiffinProviderModel({
    required this.id,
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
    required this.profileImageUrl,
    required this.isAcceptingTrialOrders,
    required this.isAcceptingSubscriptions,
  });

  factory TiffinProviderModel.fromJson(Map<String, dynamic> json) {
    return TiffinProviderModel(
      id: json['id'] as String? ?? '',
      kitchenName: json['kitchen_name'] as String? ?? '',
      ownerName: json['owner_name'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      area: json['area'] as String? ?? '',
      address: json['address'] as String? ?? '',
      foodType: json['food_type'] as String? ?? 'veg',
      lunchPrice: (json['lunch_price'] as num?)?.toDouble() ?? 0.0,
      dinnerPrice: (json['dinner_price'] as num?)?.toDouble() ?? 0.0,
      monthlyPrice: (json['monthly_price'] as num?)?.toDouble() ?? 0.0,
      deliveryAvailable: json['delivery_available'] as bool? ?? false,
      deliveryAreas: (json['delivery_areas'] as List?)?.map((e) => e as String).toList() ?? [],
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      totalReviews: json['total_reviews'] as int? ?? 0,
      status: json['status'] as String? ?? 'active',
      profileImageUrl: json['profile_image_url'] as String? ?? '',
      isAcceptingTrialOrders: json['is_accepting_trial_orders'] as bool? ?? true,
      isAcceptingSubscriptions: json['is_accepting_subscriptions'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'kitchen_name': kitchenName,
      'owner_name': ownerName,
      'phone': phone,
      'area': area,
      'address': address,
      'food_type': foodType,
      'lunch_price': lunchPrice,
      'dinner_price': dinnerPrice,
      'monthly_price': monthlyPrice,
      'delivery_available': deliveryAvailable,
      'delivery_areas': deliveryAreas,
      'rating': rating,
      'total_reviews': totalReviews,
      'status': status,
      'profile_image_url': profileImageUrl,
      'is_accepting_trial_orders': isAcceptingTrialOrders,
      'is_accepting_subscriptions': isAcceptingSubscriptions,
    };
  }
}
