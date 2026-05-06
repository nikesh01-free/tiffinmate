import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../providers/mock_provider_auth_provider.dart';
import '../../widgets/buttons/app_button.dart';
import '../../widgets/inputs/app_input.dart';
import '../../models/provider_model.dart';
import '../../core/utils/validators.dart';

class EditProviderProfileScreen extends StatefulWidget {
  const EditProviderProfileScreen({super.key});

  @override
  State<EditProviderProfileScreen> createState() => _EditProviderProfileScreenState();
}

class _EditProviderProfileScreenState extends State<EditProviderProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _kitchenNameController;
  late TextEditingController _ownerNameController;
  late TextEditingController _phoneController;
  late TextEditingController _areaController;
  late TextEditingController _addressController;
  late TextEditingController _lunchPriceController;
  late TextEditingController _dinnerPriceController;
  late TextEditingController _monthlyPriceController;
  late TextEditingController _deliveryAreasController;
  
  FoodType _foodType = FoodType.veg;
  bool _deliveryAvailable = true;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<MockProviderAuthProvider>(context, listen: false).currentProvider!;
    _kitchenNameController = TextEditingController(text: provider.kitchenName);
    _ownerNameController = TextEditingController(text: provider.ownerName);
    _phoneController = TextEditingController(text: provider.phone);
    _areaController = TextEditingController(text: provider.area);
    _addressController = TextEditingController(text: provider.address);
    _lunchPriceController = TextEditingController(text: provider.lunchPrice.toString());
    _dinnerPriceController = TextEditingController(text: provider.dinnerPrice.toString());
    _monthlyPriceController = TextEditingController(text: provider.monthlyPrice.toString());
    _deliveryAreasController = TextEditingController(text: provider.deliveryAreas.join(', '));
    _foodType = provider.foodType;
    _deliveryAvailable = provider.deliveryAvailable;
  }

  @override
  void dispose() {
    _kitchenNameController.dispose();
    _ownerNameController.dispose();
    _phoneController.dispose();
    _areaController.dispose();
    _addressController.dispose();
    _lunchPriceController.dispose();
    _dinnerPriceController.dispose();
    _monthlyPriceController.dispose();
    _deliveryAreasController.dispose();
    super.dispose();
  }

  void _saveProfile() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      
      await Future.delayed(const Duration(seconds: 1));
      
      if (!mounted) return;

      final authProvider = Provider.of<MockProviderAuthProvider>(context, listen: false);
      final currentProvider = authProvider.currentProvider!;
      
      final updatedProvider = currentProvider.copyWith(
        kitchenName: _kitchenNameController.text.trim(),
        ownerName: _ownerNameController.text.trim(),
        phone: _phoneController.text.trim(),
        area: _areaController.text.trim(),
        address: _addressController.text.trim(),
        foodType: _foodType,
        lunchPrice: double.parse(_lunchPriceController.text),
        dinnerPrice: double.parse(_dinnerPriceController.text),
        monthlyPrice: double.parse(_monthlyPriceController.text),
        deliveryAvailable: _deliveryAvailable,
        deliveryAreas: _deliveryAreasController.text.split(',').map((e) => e.trim()).toList(),
      );

      authProvider.updateProvider(updatedProvider);
      
      setState(() => _isLoading = false);
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile updated successfully.')),
        );
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppInput(
                label: 'Kitchen Name',
                controller: _kitchenNameController,
                validator: (v) => AppValidators.validateMinLength(v, 2, 'Kitchen Name'),
              ),
              const SizedBox(height: 16),
              AppInput(
                label: 'Owner Name',
                controller: _ownerNameController,
                validator: (v) => AppValidators.validateMinLength(v, 2, 'Owner Name'),
              ),
              const SizedBox(height: 16),
              AppInput(
                label: 'Phone Number',
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                validator: AppValidators.validatePhone,
              ),
              const SizedBox(height: 16),
              AppInput(
                label: 'Area',
                controller: _areaController,
                validator: (v) => AppValidators.validateRequired(v, 'Area'),
              ),
              const SizedBox(height: 16),
              AppInput(
                label: 'Full Address',
                controller: _addressController,
                maxLines: 3,
                validator: AppValidators.validateAddress,
              ),
              const SizedBox(height: 24),
              Text('Food Type', style: AppTextStyles.label),
              RadioGroup<FoodType>(
                groupValue: _foodType,
                onChanged: (v) {
                  if (v != null) setState(() => _foodType = v);
                },
                child: Row(
                  children: FoodType.values.map((type) {
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _foodType = type),
                        child: Row(
                          children: [
                            Radio<FoodType>(value: type),
                            Flexible(
                              child: Text(
                                type.label,
                                style: AppTextStyles.xs,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: AppInput(
                      label: 'Lunch Price',
                      controller: _lunchPriceController,
                      keyboardType: TextInputType.number,
                      validator: (v) => AppValidators.validatePrice(v, 'Lunch Price'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: AppInput(
                      label: 'Dinner Price',
                      controller: _dinnerPriceController,
                      keyboardType: TextInputType.number,
                      validator: (v) => AppValidators.validatePrice(v, 'Dinner Price'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              AppInput(
                label: 'Monthly Subscription Price',
                controller: _monthlyPriceController,
                keyboardType: TextInputType.number,
                validator: (v) => AppValidators.validatePrice(v, 'Monthly Price'),
              ),
              const SizedBox(height: 24),
              SwitchListTile(
                title: const Text('Delivery Available'),
                value: _deliveryAvailable,
                onChanged: (v) => setState(() => _deliveryAvailable = v),
                contentPadding: EdgeInsets.zero,
                activeThumbColor: AppColors.primary500,
              ),
              if (_deliveryAvailable) ...[
                const SizedBox(height: 8),
                AppInput(
                  label: 'Delivery Areas (comma separated)',
                  controller: _deliveryAreasController,
                  hint: 'e.g. Nikol, Naroda, Vastral',
                  validator: (v) => (_deliveryAvailable && (v == null || v.isEmpty)) ? 'Delivery areas required' : null,
                ),
              ],
              const SizedBox(height: 40),
              AppButton(
                label: 'Save Profile',
                isLoading: _isLoading,
                onPressed: _saveProfile,
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
