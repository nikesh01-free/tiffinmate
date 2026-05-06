import 'package:flutter/material.dart';

class CustomerProvider with ChangeNotifier {
  String? _customerId = 'cust_01';
  String _name = 'Nikesh Prajapati';
  final String _email = 'customer@test.com';
  String _phone = '9876543210';
  String _address = 'Vastral, Ahmedabad, Gujarat';
  bool _isLoading = false;

  String? get customerId => _customerId;
  String get name => _name;
  String get email => _email;
  String get phone => _phone;
  String get address => _address;
  bool get isLoading => _isLoading;

  void setCustomerId(String? id) {
    _customerId = id;
    notifyListeners();
  }

  Future<void> updateProfile({
    required String name,
    required String phone,
    required String address,
  }) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 800));

    _name = name;
    _phone = phone;
    _address = address;
    _isLoading = false;
    notifyListeners();
  }

  void logout() {
    _customerId = null;
    notifyListeners();
  }
}
