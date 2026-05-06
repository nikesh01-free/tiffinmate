class AdminUserModel {
  final String id;
  final String fullName;
  final String email;
  final String role;
  final bool isBlocked;
  final String? phone;
  final String? area;

  AdminUserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.role,
    this.isBlocked = false,
    this.phone,
    this.area,
  });

  AdminUserModel copyWith({
    String? id,
    String? fullName,
    String? email,
    String? role,
    bool? isBlocked,
    String? phone,
    String? area,
  }) {
    return AdminUserModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      role: role ?? this.role,
      isBlocked: isBlocked ?? this.isBlocked,
      phone: phone ?? this.phone,
      area: area ?? this.area,
    );
  }
}
