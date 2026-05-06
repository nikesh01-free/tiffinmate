import 'package:flutter/material.dart';
import '../models/complaint_model.dart';
import '../core/mock/mock_admin_complaints.dart';

class ComplaintProvider extends ChangeNotifier {
  final List<ComplaintModel> _complaints = [...mockAdminComplaints];

  List<ComplaintModel> get complaints => _complaints;

  void updateComplaintStatus(String id, ComplaintStatus status) {
    final index = _complaints.indexWhere((c) => c.id == id);
    if (index != -1) {
      _complaints[index] = _complaints[index].copyWith(status: status);
      notifyListeners();
    }
  }

  List<ComplaintModel> getRecentComplaints({int limit = 5}) {
    final sorted = [..._complaints]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted.take(limit).toList();
  }
}
