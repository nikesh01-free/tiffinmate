class MenuModel {
  final String id;
  final String providerId;
  final DateTime menuDate;
  final String lunchMenu;
  final String dinnerMenu;
  final String? specialItem;
  final String? imageUrl;

  MenuModel({
    required this.id,
    required this.providerId,
    required this.menuDate,
    required this.lunchMenu,
    required this.dinnerMenu,
    this.specialItem,
    this.imageUrl,
  });

  factory MenuModel.fromJson(Map<String, dynamic> json) {
    return MenuModel(
      id: json['id'] as String? ?? '',
      providerId: json['provider_id'] as String? ?? '',
      menuDate: json['menu_date'] != null 
          ? DateTime.parse(json['menu_date'] as String) 
          : DateTime.now(),
      lunchMenu: json['lunch_menu'] as String? ?? '',
      dinnerMenu: json['dinner_menu'] as String? ?? '',
      specialItem: json['special_item'] as String?,
      imageUrl: json['image_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'provider_id': providerId,
      'menu_date': menuDate.toIso8601String(),
      'lunch_menu': lunchMenu,
      'dinner_menu': dinnerMenu,
      'special_item': specialItem,
      'image_url': imageUrl,
    };
  }
}
