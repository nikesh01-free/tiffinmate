import '../../models/admin_order_model.dart';
import '../../models/admin_provider_model.dart';
import '../../models/complaint_model.dart';

class DisplayHelper {
  DisplayHelper._();

  static String getOrderTypeLabel(OrderType type) {
    switch (type) {
      case OrderType.trial:
        return 'Trial';
      case OrderType.subscription:
        return 'Subscription';
    }
  }

  static String getOrderStatusLabel(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.accepted:
        return 'Accepted';
      case OrderStatus.rejected:
        return 'Rejected';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }

  static String getProviderStatusLabel(ProviderStatus status) {
    switch (status) {
      case ProviderStatus.pending:
        return 'Pending';
      case ProviderStatus.approved:
        return 'Approved';
      case ProviderStatus.rejected:
        return 'Rejected';
      case ProviderStatus.blocked:
        return 'Blocked';
    }
  }

  static String getComplaintStatusLabel(ComplaintStatus status) {
    switch (status) {
      case ComplaintStatus.open:
        return 'Open';
      case ComplaintStatus.inReview:
        return 'In Review';
      case ComplaintStatus.resolved:
        return 'Resolved';
      case ComplaintStatus.closed:
        return 'Closed';
    }
  }
}
