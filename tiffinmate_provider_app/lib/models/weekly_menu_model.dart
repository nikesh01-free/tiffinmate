class WeeklyMenuDayModel {
  final String dayName;
  final String lunchMenu;
  final String dinnerMenu;
  final String? specialItem;
  final bool isEnabled;

  WeeklyMenuDayModel({
    required this.dayName,
    this.lunchMenu = '',
    this.dinnerMenu = '',
    this.specialItem,
    this.isEnabled = false,
  });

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

  Map<String, dynamic> toJson() {
    return {
      'dayName': dayName,
      'lunchMenu': lunchMenu,
      'dinnerMenu': dinnerMenu,
      'specialItem': specialItem,
      'isEnabled': isEnabled,
    };
  }

  factory WeeklyMenuDayModel.fromJson(Map<String, dynamic> json) {
    return WeeklyMenuDayModel(
      dayName: json['dayName'] as String,
      lunchMenu: json['lunchMenu'] as String? ?? '',
      dinnerMenu: json['dinnerMenu'] as String? ?? '',
      specialItem: json['specialItem'] as String?,
      isEnabled: json['isEnabled'] as bool? ?? false,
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

  WeeklyMenuModel copyWith({
    String? weekTitle,
    List<WeeklyMenuDayModel>? days,
    DateTime? updatedAt,
  }) {
    return WeeklyMenuModel(
      id: id,
      providerId: providerId,
      weekTitle: weekTitle ?? this.weekTitle,
      days: days ?? this.days,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'providerId': providerId,
      'weekTitle': weekTitle,
      'days': days.map((d) => d.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory WeeklyMenuModel.fromJson(Map<String, dynamic> json) {
    return WeeklyMenuModel(
      id: json['id'] as String,
      providerId: json['providerId'] as String,
      weekTitle: json['weekTitle'] as String,
      days: (json['days'] as List<dynamic>)
          .map((d) => WeeklyMenuDayModel.fromJson(d as Map<String, dynamic>))
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }
}
