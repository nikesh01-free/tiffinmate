enum ComplaintStatus {
  open,
  inReview,
  resolved,
  closed,
}

class ComplaintModel {
  final String id;
  final String userName;
  final String? providerName;
  final String? orderId;
  final String title;
  final String message;
  final ComplaintStatus status;
  final DateTime createdAt;

  ComplaintModel({
    required this.id,
    required this.userName,
    this.providerName,
    this.orderId,
    required this.title,
    required this.message,
    required this.status,
    required this.createdAt,
  });

  ComplaintModel copyWith({
    String? id,
    String? userName,
    String? providerName,
    String? orderId,
    String? title,
    String? message,
    ComplaintStatus? status,
    DateTime? createdAt,
  }) {
    return ComplaintModel(
      id: id ?? this.id,
      userName: userName ?? this.userName,
      providerName: providerName ?? this.providerName,
      orderId: orderId ?? this.orderId,
      title: title ?? this.title,
      message: message ?? this.message,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
