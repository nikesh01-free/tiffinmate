import 'package:flutter/material.dart';
import '../models/admin_user_model.dart';
import '../core/mock/mock_admin_users.dart';

class AdminUserProvider extends ChangeNotifier {
  final List<AdminUserModel> _users = [...mockAdminUsers];

  List<AdminUserModel> get users => _users;

  void blockUser(String id) {
    final index = _users.indexWhere((u) => u.id == id);
    if (index != -1) {
      _users[index] = _users[index].copyWith(isBlocked: true);
      notifyListeners();
    }
  }

  void unblockUser(String id) {
    final index = _users.indexWhere((u) => u.id == id);
    if (index != -1) {
      _users[index] = _users[index].copyWith(isBlocked: false);
      notifyListeners();
    }
  }
}
