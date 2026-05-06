import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../providers/order_provider.dart';
import '../../providers/mock_auth_provider.dart';
import '../../widgets/buttons/app_button.dart';
import '../../widgets/inputs/app_input.dart';
import '../../core/routes/app_routes.dart';

class SubscriptionRequestScreen extends StatefulWidget {
  final Map<String, dynamic> arguments;

  const SubscriptionRequestScreen({super.key, required this.arguments});

  @override
  State<SubscriptionRequestScreen> createState() => _SubscriptionRequestScreenState();
}

class _SubscriptionRequestScreenState extends State<SubscriptionRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  
  late String _providerId;
  late String _providerName;
  
  String _selectedMealType = 'Both';
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  
  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();
  final _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _providerId = widget.arguments['id'] ?? '';
    _providerName = widget.arguments['name'] ?? '';
    
    // Set default phone from auth provider
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final auth = context.read<MockAuthProvider>();
      if (auth.currentUser != null) {
        _phoneController.text = auth.currentUser!.phone;
      }
    });
  }

  @override
  void dispose() {
    _addressController.dispose();
    _phoneController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _handleSubmit() async {
    if (_formKey.currentState!.validate()) {
      final orderProvider = context.read<OrderProvider>();
      final authProvider = context.read<MockAuthProvider>();
      
      final success = await orderProvider.submitSubscriptionRequest(
        customerId: authProvider.currentUser?.id ?? 'guest',
        providerId: _providerId,
        providerName: _providerName,
        mealType: _selectedMealType,
        startDate: _selectedDate,
        address: _addressController.text,
        phone: _phoneController.text,
        notes: _notesController.text,
      );

      if (mounted) {
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Subscription request submitted.')),
          );
          Navigator.pushReplacementNamed(context, AppRoutes.myOrders);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(orderProvider.errorMessage ?? 'Submission failed'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_providerId.isEmpty || _providerName.isEmpty) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: AppColors.error),
              const SizedBox(height: 16),
              const Text('Provider information is missing.', style: TextStyle(fontWeight: FontWeight.bold)),
              const Text('Please go back and try again.'),
              const SizedBox(height: 24),
              AppButton(label: 'Go Back', onPressed: () => Navigator.pop(context)),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Monthly Subscription'),
      ),
      body: Consumer<OrderProvider>(
        builder: (context, provider, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.s4),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Subscribing to: $_providerName',
                    style: AppTextStyles.lg.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: AppSpacing.s6),
                  
                  const Text('Meal Type', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: _ChoiceChip(
                          label: 'Lunch', 
                          isSelected: _selectedMealType == 'Lunch',
                          onTap: () => setState(() => _selectedMealType = 'Lunch'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _ChoiceChip(
                          label: 'Dinner', 
                          isSelected: _selectedMealType == 'Dinner',
                          onTap: () => setState(() => _selectedMealType = 'Dinner'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _ChoiceChip(
                          label: 'Both', 
                          isSelected: _selectedMealType == 'Both',
                          onTap: () => setState(() => _selectedMealType = 'Both'),
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: AppSpacing.s6),
                  
                  InkWell(
                    onTap: _selectDate,
                    child: IgnorePointer(
                      child: AppInput(
                        label: 'Start Date',
                        hintText: 'Select Date',
                        prefixIcon: const Icon(Icons.calendar_today),
                        controller: TextEditingController(
                          text: '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                        ),
                        validator: (value) => value == null || value.isEmpty ? 'Please select a valid start date.' : null,
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: AppSpacing.s4),
                  AppInput(
                    label: 'Delivery Address',
                    hintText: 'Enter full address',
                    controller: _addressController,
                    maxLines: 3,
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Please enter delivery address.';
                      if (value.length < 10) return 'Address must be at least 10 characters.';
                      return null;
                    },
                  ),
                  
                  const SizedBox(height: AppSpacing.s4),
                  AppInput(
                    label: 'Phone Number',
                    hintText: 'Enter your phone',
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Please enter phone number.';
                      if (value.length != 10) return 'Please enter a valid 10-digit phone number.';
                      return null;
                    },
                  ),
                  
                  const SizedBox(height: AppSpacing.s4),
                  AppInput(
                    label: 'Notes (Optional)',
                    hintText: 'Any specific instructions...',
                    controller: _notesController,
                    maxLines: 2,
                    validator: (value) {
                      if (value != null && value.length > 500) return 'Notes must be under 500 characters.';
                      return null;
                    },
                  ),
                  
                  const SizedBox(height: AppSpacing.s8),
                  AppButton(
                    label: 'Submit Subscription Request',
                    isLoading: provider.isLoading,
                    onPressed: _handleSubmit,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ChoiceChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _ChoiceChip({required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary50.withValues(alpha: 0.5) : Colors.transparent,
          border: Border.all(color: isSelected ? AppColors.primary600 : AppColors.neutral300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label, 
          textAlign: TextAlign.center, 
          style: AppTextStyles.base.copyWith(
            color: isSelected ? AppColors.primary700 : AppColors.neutral700, 
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
