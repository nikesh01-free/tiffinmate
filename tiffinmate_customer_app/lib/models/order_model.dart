
enum OrderType {
  trial,
  subscription,
}

enum OrderStatus {
  pending,
  accepted,
  rejected,
  completed,
  cancelled,
}

class OrderModel {
  final String id;
  final String customerId;
  final String providerId;
  final String providerName;
  final OrderType orderType;
  final String mealType; // e.g., 'Lunch', 'Dinner', 'Both'
  final DateTime orderDate;
  final String address;
  final String phone;
  final String? notes;
  final OrderStatus status;
  final String? rejectionReason;
  final DateTime createdAt;
  final DateTime updatedAt;

  OrderModel({
    required this.id,
    required this.customerId,
    required this.providerId,
    required this.providerName,
    required this.orderType,
    required this.mealType,
    required this.orderDate,
    required this.address,
    required this.phone,
    this.notes,
    required this.status,
    this.rejectionReason,
    required this.createdAt,
    required this.updatedAt,
  });

  OrderModel copyWith({
    String? id,
    String? customerId,
    String? providerId,
    String? providerName,
    OrderType? orderType,
    String? mealType,
    DateTime? orderDate,
    String? address,
    String? phone,
    String? notes,
    OrderStatus? status,
    String? rejectionReason,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OrderModel(
      id: id ?? this.id,
      customerId: customerId ?? this.customerId,
      providerId: providerId ?? this.providerId,
      providerName: providerName ?? this.providerName,
      orderType: orderType ?? this.orderType,
      mealType: mealType ?? this.mealType,
      orderDate: orderDate ?? this.orderDate,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      rejectionReason: rejectionReason ?? this.rejectionReason,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customerId': customerId,
      'providerId': providerId,
      'providerName': providerName,
      'orderType': orderType.name,
      'mealType': mealType,
      'orderDate': orderDate.toIso8601String(),
      'address': address,
      'phone': phone,
      'notes': notes,
      'status': status.name,
      'rejectionReason': rejectionReason,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      customerId: json['customerId'],
      providerId: json['providerId'],
      providerName: json['providerName'],
      orderType: OrderType.values.byName(json['orderType']),
      mealType: json['mealType'],
      orderDate: DateTime.parse(json['orderDate']),
      address: json['address'],
      phone: json['phone'],
      notes: json['notes'],
      status: OrderStatus.values.byName(json['status']),
      rejectionReason: json['rejectionReason'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
}
