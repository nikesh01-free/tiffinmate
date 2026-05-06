import 'package:flutter/material.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/auth/login_screen.dart';
import '../../screens/auth/register_screen.dart';
import '../../screens/auth/forgot_password_screen.dart';
import '../../screens/auth/complete_profile_screen.dart';
import '../../screens/customer/customer_home_screen.dart';
import '../../screens/customer/provider_detail_screen.dart';
import '../../screens/customer/trial_order_screen.dart';
import '../../screens/customer/subscription_request_screen.dart';
import '../../screens/customer/my_orders_screen.dart';
import '../../screens/customer/order_detail_screen.dart';
import '../../screens/customer/review_screen.dart';
import '../../screens/customer/customer_profile_screen.dart';
import '../../screens/customer/provider_list_screen.dart';
import '../../screens/customer/weekly_menu_view_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String completeProfile = '/complete-profile';
  static const String home = '/home';
  static const String providerList = '/provider-list';
  static const String providerDetail = '/provider-detail';
  static const String trialOrder = '/trial-order';
  static const String subscriptionRequest = '/subscription-request';
  static const String myOrders = '/my-orders';
  static const String orderDetail = '/order-detail';
  static const String review = '/review';
  static const String profile = '/profile';
  static const String weeklyMenuView = '/weekly-menu-view';

  static Map<String, WidgetBuilder> get routes => {
    splash: (context) => const SplashScreen(),
    login: (context) => const LoginScreen(),
    register: (context) => const RegisterScreen(),
    forgotPassword: (context) => const ForgotPasswordScreen(),
    completeProfile: (context) => const CompleteProfileScreen(),
    home: (context) => const CustomerHomeScreen(),
    providerList: (context) => const ProviderListScreen(),
    providerDetail: (context) {
      final args = ModalRoute.of(context)?.settings.arguments;
      final id = args is String ? args : '';
      return ProviderDetailScreen(providerId: id);
    },
    trialOrder: (context) {
      final args = ModalRoute.of(context)?.settings.arguments;
      final mapArgs = args is Map<String, dynamic> ? args : <String, dynamic>{};
      return TrialOrderScreen(arguments: mapArgs);
    },
    subscriptionRequest: (context) {
      final args = ModalRoute.of(context)?.settings.arguments;
      final mapArgs = args is Map<String, dynamic> ? args : <String, dynamic>{};
      return SubscriptionRequestScreen(arguments: mapArgs);
    },
    myOrders: (context) => const MyOrdersScreen(),
    orderDetail: (context) {
      final args = ModalRoute.of(context)?.settings.arguments;
      final id = args is String ? args : '';
      return OrderDetailScreen(orderId: id);
    },
    review: (context) {
      final args = ModalRoute.of(context)?.settings.arguments;
      final id = args is String ? args : '';
      return ReviewScreen(orderId: id);
    },
    profile: (context) => const CustomerProfileScreen(),
    weeklyMenuView: (context) {
      final args = ModalRoute.of(context)?.settings.arguments;
      final mapArgs = args is Map<String, dynamic> ? args : <String, dynamic>{};
      return WeeklyMenuViewScreen(
        providerId: mapArgs['providerId'] as String?,
        providerName: mapArgs['providerName'] as String?,
      );
    },
  };
}
