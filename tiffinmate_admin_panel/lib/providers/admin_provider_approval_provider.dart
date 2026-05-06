import 'package:flutter/material.dart';
import '../models/admin_provider_model.dart';
import '../core/mock/mock_admin_providers.dart';

class AdminProviderApprovalProvider extends ChangeNotifier {
  final List<AdminProviderModel> _providers = [...mockAdminProviders];

  List<AdminProviderModel> get providers => _providers;

  List<AdminProviderModel> getPendingProviders() {
    return _providers.where((p) => p.status == ProviderStatus.pending).toList();
  }

  void approveProvider(String id) {
    final index = _providers.indexWhere((p) => p.id == id);
    if (index != -1) {
      _providers[index] = _providers[index].copyWith(status: ProviderStatus.approved);
      notifyListeners();
    }
  }

  void rejectProvider(String id, String reason) {
    final index = _providers.indexWhere((p) => p.id == id);
    if (index != -1) {
      _providers[index] = _providers[index].copyWith(
        status: ProviderStatus.rejected,
        rejectionReason: reason,
      );
      notifyListeners();
    }
  }

  void blockProvider(String id) {
    final index = _providers.indexWhere((p) => p.id == id);
    if (index != -1) {
      _providers[index] = _providers[index].copyWith(status: ProviderStatus.blocked);
      notifyListeners();
    }
  }
}
