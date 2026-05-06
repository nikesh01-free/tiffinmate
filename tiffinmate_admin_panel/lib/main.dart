import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/routes/app_routes.dart';
import 'providers/mock_admin_auth_provider.dart';
import 'providers/admin_provider_approval_provider.dart';
import 'providers/admin_user_provider.dart';
import 'providers/admin_order_provider.dart';
import 'providers/complaint_provider.dart';

void main() {
  runApp(const TiffinMateAdminApp());
}

class TiffinMateAdminApp extends StatelessWidget {
  const TiffinMateAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MockAdminAuthProvider()),
        ChangeNotifierProvider(create: (_) => AdminProviderApprovalProvider()),
        ChangeNotifierProvider(create: (_) => AdminUserProvider()),
        ChangeNotifierProvider(create: (_) => AdminOrderProvider()),
        ChangeNotifierProvider(create: (_) => ComplaintProvider()),
      ],
      child: MaterialApp(
        title: 'TiffinMate Admin',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        initialRoute: AppRoutes.splash,
        routes: AppRoutes.routes,
      ),
    );
  }
}
