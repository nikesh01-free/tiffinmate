import 'package:flutter/material.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/auth/admin_login_screen.dart';
import '../../screens/admin/admin_dashboard_screen.dart';
import '../../screens/admin/provider_approval_screen.dart';
import '../../screens/admin/admin_provider_detail_screen.dart';
import '../../screens/admin/all_users_screen.dart';
import '../../screens/admin/all_orders_screen.dart';
import '../../screens/admin/complaints_screen.dart';
import '../../screens/admin/admin_profile_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String providers = '/providers';
  static const String providerDetail = '/provider-detail';
  static const String users = '/users';
  static const String orders = '/orders';
  static const String complaints = '/complaints';
  static const String profile = '/profile';

  static Map<String, WidgetBuilder> get routes => {
        splash: (context) => const SplashScreen(),
        login: (context) => const AdminLoginScreen(),
        dashboard: (context) => const AdminDashboardScreen(),
        providers: (context) => const ProviderApprovalScreen(),
        providerDetail: (context) => const AdminProviderDetailScreen(),
        users: (context) => const AllUsersScreen(),
        orders: (context) => const AllOrdersScreen(),
        complaints: (context) => const ComplaintsScreen(),
        profile: (context) => const AdminProfileScreen(),
      };
}
