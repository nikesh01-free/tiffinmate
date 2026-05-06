class WeeklyMenuDayModel {
  final String dayName;
  final String lunchMenu;
  final String dinnerMenu;
  final String? specialItem;
  final bool isEnabled;

  WeeklyMenuDayModel({
    required this.dayName,
    required this.lunchMenu,
    required this.dinnerMenu,
    this.specialItem,
    required this.isEnabled,
  });

  factory WeeklyMenuDayModel.fromJson(Map<String, dynamic> json) {
    return WeeklyMenuDayModel(
      dayName: json['day_name'] as String? ?? '',
      lunchMenu: json['lunch_menu'] as String? ?? '',
      dinnerMenu: json['dinner_menu'] as String? ?? '',
      specialItem: json['special_item'] as String?,
      isEnabled: json['is_enabled'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'day_name': dayName,
      'lunch_menu': lunchMenu,
      'dinner_menu': dinnerMenu,
      'special_item': specialItem,
      'is_enabled': isEnabled,
    };
  }

  WeeklyMenuDayModel copyWith({
    String? dayName,
    String? lunchMenu,
    String? dinnerMenu,
    String? specialItem,
    bool? isEnabled,
  }) {
    return WeeklyMenuDayModel(
      dayName: dayName ?? this.dayName,
      lunchMenu: lunchMenu ?? this.lunchMenu,
      dinnerMenu: dinnerMenu ?? this.dinnerMenu,
      specialItem: specialItem ?? this.specialItem,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }
}

class WeeklyMenuModel {
  final String id;
  final String providerId;
  final String weekTitle;
  final List<WeeklyMenuDayModel> days;
  final DateTime createdAt;
  final DateTime updatedAt;

  WeeklyMenuModel({
    required this.id,
    required this.providerId,
    required this.weekTitle,
    required this.days,
    required this.createdAt,
    required this.updatedAt,
  });

  factory WeeklyMenuModel.fromJson(Map<String, dynamic> json) {
    return WeeklyMenuModel(
      id: json['id'] as String? ?? '',
      providerId: json['provider_id'] as String? ?? '',
      weekTitle: json['week_title'] as String? ?? '',
      days: (json['days'] as List?)
              ?.map((e) => WeeklyMenuDayModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'provider_id': providerId,
      'week_title': weekTitle,
      'days': days.map((e) => e.toJson()).toList(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  WeeklyMenuModel copyWith({
    String? id,
    String? providerId,
    String? weekTitle,
    List<WeeklyMenuDayModel>? days,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return WeeklyMenuModel(
      id: id ?? this.id,
      providerId: providerId ?? this.providerId,
      weekTitle: weekTitle ?? this.weekTitle,
      days: days ?? this.days,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
