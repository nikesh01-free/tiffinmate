import 'package:flutter/material.dart';
import '../models/weekly_menu_model.dart';
import '../core/mock/mock_weekly_menu.dart';

class WeeklyMenuProvider extends ChangeNotifier {
  WeeklyMenuModel? _weeklyMenu;
  bool _isLoading = false;
  String? _errorMessage;
  bool _isDirty = false;

  WeeklyMenuModel? get weeklyMenu => _weeklyMenu;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isDirty => _isDirty;

  Future<void> loadWeeklyMenu() async {
    _isLoading = true;
    _errorMessage = null;
    _isDirty = false;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));
    _weeklyMenu = mockWeeklyMenu.copyWith(
      days: defaultWeeklyMenuDays.map((d) => d.copyWith()).toList(),
    );

    _isLoading = false;
    notifyListeners();
  }

  void updateDayMenu({
    required String dayName,
    required bool isEnabled,
    required String lunchMenu,
    required String dinnerMenu,
    required String specialItem,
  }) {
    if (_weeklyMenu == null) return;

    final updatedDays = _weeklyMenu!.days.map((day) {
      if (day.dayName == dayName) {
        return day.copyWith(
          isEnabled: isEnabled,
          lunchMenu: lunchMenu,
          dinnerMenu: dinnerMenu,
          specialItem: specialItem.isEmpty ? null : specialItem,
        );
      }
      return day;
    }).toList();

    _weeklyMenu = _weeklyMenu!.copyWith(days: updatedDays);
    _isDirty = true;
    notifyListeners();
  }

  /// Returns true on success, false on validation failure.
  Future<bool> saveWeeklyMenu() async {
    if (_weeklyMenu == null) return false;

    _errorMessage = null;

    // Validation
    final enabledDays = _weeklyMenu!.days.where((d) => d.isEnabled).toList();
    if (enabledDays.isEmpty) {
      _errorMessage = 'Please enable at least one day.';
      notifyListeners();
      return false;
    }

    for (final day in enabledDays) {
      if (day.lunchMenu.trim().isEmpty && day.dinnerMenu.trim().isEmpty) {
        _errorMessage = 'Please enter lunch or dinner menu for ${day.dayName}.';
        notifyListeners();
        return false;
      }
      if (day.specialItem != null && day.specialItem!.length > 255) {
        _errorMessage = 'Special item must be under 255 characters.';
        notifyListeners();
        return false;
      }
      if (day.lunchMenu.length > 500 || day.dinnerMenu.length > 500) {
        _errorMessage = 'Menu text must be under 500 characters.';
        notifyListeners();
        return false;
      }
    }

    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    _weeklyMenu = _weeklyMenu!.copyWith(updatedAt: DateTime.now());
    _isDirty = false;
    _isLoading = false;
    notifyListeners();
    return true;
  }

  void resetWeeklyMenu() {
    _weeklyMenu = mockWeeklyMenu.copyWith(
      days: defaultWeeklyMenuDays.map((d) => d.copyWith()).toList(),
      updatedAt: DateTime.now(),
    );
    _errorMessage = null;
    _isDirty = false;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
