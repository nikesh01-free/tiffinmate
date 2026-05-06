class AppStatusHelper {
  AppStatusHelper._();

  static String getOrderStatusLabel(String status) {
    switch (status.toLowerCase()) {
      case 'pending': return 'Pending';
      case 'accepted': return 'Accepted';
      case 'rejected': return 'Rejected';
      case 'delivered': return 'Delivered';
      case 'cancelled': return 'Cancelled';
      default: return 'Unknown';
    }
  }

  static String getProviderStatusLabel(String status) {
    switch (status.toLowerCase()) {
      case 'pending': return 'Pending Approval';
      case 'approved': return 'Approved';
      case 'rejected': return 'Rejected';
      case 'blocked': return 'Blocked';
      default: return 'Unknown';
    }
  }

  static String getComplaintStatusLabel(String status) {
    switch (status.toLowerCase()) {
      case 'open': return 'Open';
      case 'inreview': return 'In Review';
      case 'resolved': return 'Resolved';
      case 'closed': return 'Closed';
      default: return 'Unknown';
    }
  }

  static String getStatusColorName(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
      case 'open':
      case 'inreview':
        return 'warning';
      case 'accepted':
      case 'approved':
      case 'resolved':
      case 'delivered':
        return 'success';
      case 'rejected':
      case 'error':
      case 'blocked':
        return 'error';
      case 'cancelled':
      case 'closed':
        return 'neutral';
      default:
        return 'info';
    }
  }
}
