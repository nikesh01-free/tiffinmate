import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/routes/app_routes.dart';
import 'providers/mock_provider_auth_provider.dart';
import 'providers/provider_order_provider.dart';
import 'providers/provider_menu_provider.dart';
import 'providers/provider_dashboard_provider.dart';
import 'providers/provider_profile_provider.dart';
import 'providers/weekly_menu_provider.dart';

void main() {
  runApp(const TiffinMateProviderApp());
}

class TiffinMateProviderApp extends StatelessWidget {
  const TiffinMateProviderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MockProviderAuthProvider()),
        ChangeNotifierProvider(create: (_) => ProviderOrderProvider()),
        ChangeNotifierProvider(create: (_) => ProviderMenuProvider()),
        ChangeNotifierProvider(create: (_) => ProviderDashboardProvider()),
        ChangeNotifierProvider(create: (_) => ProviderProfileProvider()),
        ChangeNotifierProvider(create: (_) => WeeklyMenuProvider()),
      ],
      child: MaterialApp(
        title: 'TiffinMate Provider',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        initialRoute: AppRoutes.splash,
        routes: AppRoutes.routes,
      ),
    );
  }
}
