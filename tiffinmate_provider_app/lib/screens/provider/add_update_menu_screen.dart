import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../providers/provider_menu_provider.dart';
import '../../widgets/buttons/app_button.dart';
import '../../widgets/inputs/app_input.dart';
import '../../widgets/navigation/provider_bottom_nav.dart';

class AddUpdateMenuScreen extends StatefulWidget {
  const AddUpdateMenuScreen({super.key});

  @override
  State<AddUpdateMenuScreen> createState() => _AddUpdateMenuScreenState();
}

class _AddUpdateMenuScreenState extends State<AddUpdateMenuScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _lunchController;
  late TextEditingController _dinnerController;
  late TextEditingController _specialController;

  @override
  void initState() {
    super.initState();
    final menu = Provider.of<ProviderMenuProvider>(context, listen: false).menu;
    _lunchController = TextEditingController(text: menu.lunchMenu);
    _dinnerController = TextEditingController(text: menu.dinnerMenu);
    _specialController = TextEditingController(text: menu.specialItem ?? '');
  }

  @override
  void dispose() {
    _lunchController.dispose();
    _dinnerController.dispose();
    _specialController.dispose();
    super.dispose();
  }

  void _saveMenu() async {
    if (_formKey.currentState!.validate()) {
      if (_lunchController.text.isEmpty && _dinnerController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('At least lunch or dinner menu is required.')),
        );
        return;
      }

      final menuProvider = Provider.of<ProviderMenuProvider>(context, listen: false);
      
      final updatedMenu = menuProvider.menu.copyWith(
        lunchMenu: _lunchController.text.trim(),
        dinnerMenu: _dinnerController.text.trim(),
        specialItem: _specialController.text.trim(),
        updatedAt: DateTime.now(),
      );

      await menuProvider.updateMenu(updatedMenu);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Today’s menu updated.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = Provider.of<ProviderMenuProvider>(context).isLoading;

    return Scaffold(
      appBar: AppBar(title: const Text('Today\'s Menu')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildImagePlaceholder(),
              const SizedBox(height: 24),
              AppInput(
                label: 'Lunch Menu',
                hint: 'e.g. Roti, Dal, Rice, Sabji',
                controller: _lunchController,
                maxLines: 3,
              ),
              const SizedBox(height: 24),
              AppInput(
                label: 'Dinner Menu',
                hint: 'e.g. Khichdi, Kadhi, Bhakri',
                controller: _dinnerController,
                maxLines: 3,
              ),
              const SizedBox(height: 24),
              AppInput(
                label: 'Special Item (Optional)',
                hint: 'e.g. Gulab Jamun, Buttermilk',
                controller: _specialController,
                validator: (v) => (v != null && v.length > 255) ? 'Max 255 characters' : null,
              ),
              const SizedBox(height: 40),
              AppButton(
                label: 'Save Menu',
                isLoading: isLoading,
                onPressed: _saveMenu,
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const ProviderBottomNav(currentIndex: 2),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      width: double.infinity,
      height: 180,
      decoration: BoxDecoration(
        color: AppColors.neutral100,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.neutral200),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.add_a_photo_outlined, size: 48, color: AppColors.neutral400),
          const SizedBox(height: 12),
          Text(
            'Add Menu Photo (Optional)',
            style: AppTextStyles.sm.copyWith(color: AppColors.neutral500),
          ),
          Text(
            'Coming Soon',
            style: AppTextStyles.xs.copyWith(color: AppColors.neutral400),
          ),
        ],
      ),
    );
  }
}
