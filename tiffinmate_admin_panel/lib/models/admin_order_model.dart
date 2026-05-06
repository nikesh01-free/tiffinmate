enum OrderType { trial, subscription }

enum OrderStatus {
  pending,
  accepted,
  rejected,
  delivered,
  cancelled,
}

class AdminOrderModel {
  final String id;
  final String customerName;
  final String customerPhone;
  final String customerAddress;
  final String providerName;
  final String providerId;
  final OrderType type;
  final String mealType; // Veg/Non-Veg
  final DateTime date;
  final OrderStatus status;
  final String? notes;
  final String? rejectionReason;

  AdminOrderModel({
    required this.id,
    required this.customerName,
    required this.customerPhone,
    required this.customerAddress,
    required this.providerName,
    required this.providerId,
    required this.type,
    required this.mealType,
    required this.date,
    required this.status,
    this.notes,
    this.rejectionReason,
  });

  AdminOrderModel copyWith({
    String? id,
    String? customerName,
    String? customerPhone,
    String? customerAddress,
    String? providerName,
    String? providerId,
    OrderType? type,
    String? mealType,
    DateTime? date,
    OrderStatus? status,
    String? notes,
    String? rejectionReason,
  }) {
    return AdminOrderModel(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      customerAddress: customerAddress ?? this.customerAddress,
      providerName: providerName ?? this.providerName,
      providerId: providerId ?? this.providerId,
      type: type ?? this.type,
      mealType: mealType ?? this.mealType,
      date: date ?? this.date,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      rejectionReason: rejectionReason ?? this.rejectionReason,
    );
  }
}
