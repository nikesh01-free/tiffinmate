class ProviderMenuModel {
  final String providerId;
  final String lunchMenu;
  final String dinnerMenu;
  final String? specialItem;
  final String? imageUrl;
  final DateTime updatedAt;

  ProviderMenuModel({
    required this.providerId,
    required this.lunchMenu,
    required this.dinnerMenu,
    this.specialItem,
    this.imageUrl,
    required this.updatedAt,
  });

  ProviderMenuModel copyWith({
    String? lunchMenu,
    String? dinnerMenu,
    String? specialItem,
    String? imageUrl,
    DateTime? updatedAt,
  }) {
    return ProviderMenuModel(
      providerId: providerId,
      lunchMenu: lunchMenu ?? this.lunchMenu,
      dinnerMenu: dinnerMenu ?? this.dinnerMenu,
      specialItem: specialItem ?? this.specialItem,
      imageUrl: imageUrl ?? this.imageUrl,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
