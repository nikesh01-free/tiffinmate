enum OrderType { trial, subscription }
enum OrderStatus { pending, accepted, rejected, delivered, cancelled }
enum MealType { lunch, dinner, both }

class ProviderOrderModel {
  final String id;
  final String customerName;
  final String customerPhone;
  final String customerAddress;
  final String providerId;
  final OrderType orderType;
  final MealType mealType;
  final DateTime orderDate;
  final OrderStatus status;
  final String? notes;
  final String? rejectionReason;

  ProviderOrderModel({
    required this.id,
    required this.customerName,
    required this.customerPhone,
    required this.customerAddress,
    required this.providerId,
    required this.orderType,
    required this.mealType,
    required this.orderDate,
    required this.status,
    this.notes,
    this.rejectionReason,
  });

  ProviderOrderModel copyWith({
    OrderStatus? status,
    String? rejectionReason,
  }) {
    return ProviderOrderModel(
      id: id,
      customerName: customerName,
      customerPhone: customerPhone,
      customerAddress: customerAddress,
      providerId: providerId,
      orderType: orderType,
      mealType: mealType,
      orderDate: orderDate,
      status: status ?? this.status,
      notes: notes,
      rejectionReason: rejectionReason ?? this.rejectionReason,
    );
  }
}
