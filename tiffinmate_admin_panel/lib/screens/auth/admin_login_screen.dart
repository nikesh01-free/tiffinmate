import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../providers/mock_admin_auth_provider.dart';
import '../../widgets/buttons/app_button.dart';
import '../../widgets/inputs/app_input.dart';
import '../../widgets/cards/app_card.dart';

class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'admin@test.com');
  final _passwordController = TextEditingController(text: '123456');

  Future<void> _login() async {
    if (_formKey.currentState!.validate()) {
      final success = await context.read<MockAdminAuthProvider>().login(
            _emailController.text,
            _passwordController.text,
          );
      if (success && mounted) {
        Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Invalid credentials')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.neutral100,
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 400),
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.lunch_dining, color: AppColors.primary500, size: 64),
                  const SizedBox(height: 16),
                  Text('TiffinMate Admin', style: AppTextStyles.h2),
                  const SizedBox(height: 8),
                  Text(
                    'Login to manage your kitchen network',
                    style: AppTextStyles.bodyS.copyWith(color: AppColors.neutral500),
                  ),
                  const SizedBox(height: 32),
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AppInput(
                          label: 'Email Address',
                          hint: 'Enter admin email',
                          controller: _emailController,
                          prefixIcon: Icons.email_outlined,
                          validator: (v) => v!.isEmpty ? 'Email is required' : null,
                        ),
                        const SizedBox(height: 16),
                        AppInput(
                          label: 'Password',
                          hint: 'Enter password',
                          controller: _passwordController,
                          isPassword: true,
                          prefixIcon: Icons.lock_outline,
                          validator: (v) => v!.isEmpty ? 'Password is required' : null,
                        ),
                        const SizedBox(height: 32),
                        Consumer<MockAdminAuthProvider>(
                          builder: (context, auth, _) {
                            return AppButton(
                              text: 'Login',
                              isLoading: auth.isLoading,
                              onPressed: _login,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
