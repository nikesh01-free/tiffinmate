import 'package:flutter/material.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/auth/provider_login_screen.dart';
import '../../screens/provider/provider_dashboard_screen.dart';
import '../../screens/provider/provider_orders_screen.dart';
import '../../screens/provider/add_update_menu_screen.dart';
import '../../screens/provider/provider_profile_screen.dart';
import '../../screens/provider/edit_provider_profile_screen.dart';
import '../../screens/provider/provider_order_detail_screen.dart';
import '../../screens/provider/provider_settings_screen.dart';
import '../../screens/provider/weekly_menu_screen.dart';
import '../../screens/auth/forgot_password_screen.dart';
import '../../screens/error/not_found_screen.dart';
import '../../screens/error/offline_screen.dart';
import '../../screens/error/server_error_screen.dart';
import '../../screens/error/unauthorized_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String orders = '/orders';
  static const String orderDetail = '/order-detail';
  static const String menu = '/menu';
  static const String weeklyMenu = '/provider/weekly-menu';
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String settings = '/settings';
  static const String forgotPassword = '/forgot-password';
  static const String notFound = '/not-found';
  static const String offline = '/offline';
  static const String serverError = '/server-error';
  static const String unauthorized = '/unauthorized';

  static Map<String, WidgetBuilder> get routes => {
        splash: (context) => const SplashScreen(),
        login: (context) => const ProviderLoginScreen(),
        dashboard: (context) => const ProviderDashboardScreen(),
        orders: (context) => const ProviderOrdersScreen(),
        orderDetail: (context) => const ProviderOrderDetailScreen(),
        menu: (context) => const AddUpdateMenuScreen(),
        weeklyMenu: (context) => const WeeklyMenuScreen(),
        profile: (context) => const ProviderProfileScreen(),
        editProfile: (context) => const EditProviderProfileScreen(),
        settings: (context) => const ProviderSettingsScreen(),
        forgotPassword: (context) => const ForgotPasswordScreen(),
        notFound: (context) => const NotFoundScreen(),
        offline: (context) => const OfflineScreen(),
        serverError: (context) => const ServerErrorScreen(),
        unauthorized: (context) => const UnauthorizedScreen(),
      };
}
