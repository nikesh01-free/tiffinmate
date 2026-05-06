import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../providers/mock_auth_provider.dart';
import '../../widgets/buttons/app_button.dart';
import '../../widgets/inputs/app_input.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Please enter your email.';
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) return 'Please enter a valid email address.';
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Please enter your password.';
    if (value.length < 6) return 'Password must be at least 6 characters.';
    return null;
  }

  Future<void> _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      final authProvider = context.read<MockAuthProvider>();
      
      final success = await authProvider.login(
        _emailController.text.trim(),
        _passwordController.text,
      );

      if (!mounted) return;

      if (success) {
        Navigator.pushReplacementNamed(context, AppRoutes.home);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authProvider.errorMessage ?? 'Login failed'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  void _fillDemoCustomer() {
    _emailController.text = 'customer@test.com';
    _passwordController.text = '123456';
    context.read<MockAuthProvider>().clearError();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<MockAuthProvider>(
          builder: (context, auth, _) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.s6),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: AppSpacing.s12),
                    Center(
                      child: Column(
                        children: [
                          Text('TiffinMate', style: AppTextStyles.heading4xl.copyWith(color: AppColors.primary600)),
                          Text('Find homemade tiffin near you', style: AppTextStyles.base),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s10),

                    // Error Box if any
                    if (auth.errorMessage != null)
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.s3),
                        margin: const EdgeInsets.only(bottom: AppSpacing.s4),
                        decoration: BoxDecoration(
                          color: AppColors.errorLight,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.error),
                        ),
                        child: Text(
                          auth.errorMessage!,
                          style: AppTextStyles.sm.copyWith(color: AppColors.error),
                          textAlign: TextAlign.center,
                        ),
                      ),

                    AppInput(
                      label: 'Email',
                      hintText: 'customer@test.com',
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: _validateEmail,
                      onChanged: (_) => auth.clearError(),
                    ),
                    const SizedBox(height: AppSpacing.s4),
                    AppInput(
                      label: 'Password',
                      hintText: '123456',
                      controller: _passwordController,
                      isPassword: !auth.showPassword,
                      suffixIcon: IconButton(
                        icon: Icon(auth.showPassword ? Icons.visibility_off : Icons.visibility),
                        onPressed: auth.togglePasswordVisibility,
                      ),
                      validator: _validatePassword,
                      onChanged: (_) => auth.clearError(),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Checkbox(
                              value: auth.rememberMe,
                              onChanged: (_) => auth.toggleRememberMe(),
                              activeColor: AppColors.primary600,
                            ),
                            Text('Remember Me', style: AppTextStyles.sm),
                          ],
                        ),
                        TextButton(
                          onPressed: () => Navigator.pushNamed(context, AppRoutes.forgotPassword),
                          child: const Text('Forgot Password?'),
                        ),
                      ],
                    ),

                    const SizedBox(height: AppSpacing.s4),
                    AppButton(
                      label: 'Login',
                      onPressed: _handleLogin,
                      isLoading: auth.isLoading,
                    ),

                    const SizedBox(height: AppSpacing.s6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Don't have an account?"),
                        TextButton(
                          onPressed: () => Navigator.pushNamed(context, AppRoutes.register),
                          child: const Text('Register'),
                        ),
                      ],
                    ),

                    const SizedBox(height: AppSpacing.s8),
                    // Demo Credentials Helper
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.s4),
                      decoration: BoxDecoration(
                        color: AppColors.neutral100,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.neutral300),
                      ),
                      child: Column(
                        children: [
                          Text('DEBUG TOOL: TEST CREDENTIALS', style: AppTextStyles.xs.copyWith(fontWeight: FontWeight.bold)),
                          const Divider(),
                          _credentialRow('Customer', 'customer@test.com'),
                          _credentialRow('Blocked', 'blocked@test.com'),
                          _credentialRow('Provider', 'provider@test.com'),
                          const SizedBox(height: 8),
                          AppButton(
                            label: 'Fill Demo Customer',
                            onPressed: _fillDemoCustomer,
                            variant: AppButtonVariant.outline,
                            size: AppButtonSize.sm,
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: AppSpacing.s4),
                    // Simulation Toggles
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 8,
                      children: [
                        _debugToggle('Offline', auth.isOfflineMode, auth.toggleOfflineMode),
                        _debugToggle('Server Error', auth.isServerErrorMode, auth.toggleServerErrorMode),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _credentialRow(String label, String email) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('$label:', style: AppTextStyles.xs.copyWith(fontWeight: FontWeight.bold)),
          Text(email, style: AppTextStyles.xs),
        ],
      ),
    );
  }

  Widget _debugToggle(String label, bool value, VoidCallback onTap) {
    return ChoiceChip(
      label: Text(label, style: const TextStyle(fontSize: 10)),
      selected: value,
      onSelected: (_) => onTap(),
      selectedColor: AppColors.errorLight,
    );
  }
}
