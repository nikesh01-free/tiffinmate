import '../../models/customer_model.dart';

class MockUsers {
  static final CustomerModel demoCustomer = CustomerModel(
    id: 'customer_001',
    fullName: 'Rohan Patel',
    email: 'customer@test.com',
    phone: '9876543210',
    role: 'customer',
    area: 'Nikol',
    isBlocked: false,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  static final CustomerModel blockedCustomer = CustomerModel(
    id: 'customer_002',
    fullName: 'Blocked User',
    email: 'blocked@test.com',
    phone: '9876500000',
    role: 'customer',
    area: 'Naroda',
    isBlocked: true,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  static final CustomerModel providerUser = CustomerModel(
    id: 'provider_001',
    fullName: 'Provider User',
    email: 'provider@test.com',
    phone: '9876511111',
    role: 'provider',
    area: 'Nikol',
    isBlocked: false,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );
}
