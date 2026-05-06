enum ProviderStatus {
  pending,
  approved,
  rejected,
  blocked,
}

class AdminProviderModel {
  final String id;
  final String kitchenName;
  final String ownerName;
  final String email;
  final String phone;
  final String area;
  final String address;
  final String foodType;
  final double lunchPrice;
  final double dinnerPrice;
  final double monthlyPrice;
  final bool deliveryAvailable;
  final List<String> deliveryAreas;
  final double rating;
  final int totalReviews;
  final ProviderStatus status;
  final String? rejectionReason;
  final DateTime submittedDate;

  AdminProviderModel({
    required this.id,
    required this.kitchenName,
    required this.ownerName,
    required this.email,
    required this.phone,
    required this.area,
    required this.address,
    required this.foodType,
    required this.lunchPrice,
    required this.dinnerPrice,
    required this.monthlyPrice,
    required this.deliveryAvailable,
    required this.deliveryAreas,
    this.rating = 0.0,
    this.totalReviews = 0,
    required this.status,
    this.rejectionReason,
    required this.submittedDate,
  });

  AdminProviderModel copyWith({
    String? id,
    String? kitchenName,
    String? ownerName,
    String? email,
    String? phone,
    String? area,
    String? address,
    String? foodType,
    double? lunchPrice,
    double? dinnerPrice,
    double? monthlyPrice,
    bool? deliveryAvailable,
    List<String>? deliveryAreas,
    double? rating,
    int? totalReviews,
    ProviderStatus? status,
    String? rejectionReason,
    DateTime? submittedDate,
  }) {
    return AdminProviderModel(
      id: id ?? this.id,
      kitchenName: kitchenName ?? this.kitchenName,
      ownerName: ownerName ?? this.ownerName,
      email: email ?? this.email,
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
      rejectionReason: rejectionReason ?? this.rejectionReason,
      submittedDate: submittedDate ?? this.submittedDate,
    );
  }
}
