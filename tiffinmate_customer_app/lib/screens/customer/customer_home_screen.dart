import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../providers/tiffin_provider_list_provider.dart';
import '../../widgets/cards/provider_card.dart';
import '../../widgets/empty_states/app_empty_state.dart';
import '../../widgets/loaders/app_inline_loader.dart';
import '../../widgets/inputs/app_input.dart';
import '../../widgets/buttons/app_button.dart';
import '../../core/routes/app_routes.dart';
import '../../providers/mock_auth_provider.dart';
import '../../widgets/navigation/customer_bottom_nav.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  final _searchController = TextEditingController();

  final List<String> _areas = [
    'Nikol', 'Naroda', 'Maninagar', 'Bopal', 
    'Navrangpura', 'Chandkheda', 'Satellite', 'Vastral'
  ];

  final List<Map<String, String>> _foodTypes = [
    {'label': 'Veg', 'value': 'veg'},
    {'label': 'Jain', 'value': 'jain'},
    {'label': 'Non-Veg', 'value': 'non_veg'},
    {'label': 'Mixed', 'value': 'mixed'},
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header Section
            Padding(
              padding: const EdgeInsets.all(AppSpacing.s4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Consumer<MockAuthProvider>(
                        builder: (context, auth, _) {
                          final name = auth.currentUser?.fullName.split(' ')[0] ?? 'there';
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Hi, $name!', style: AppTextStyles.heading2xl),
                              Text('Find your daily tiffin', style: AppTextStyles.sm),
                            ],
                          );
                        },
                      ),
                      InkWell(
                        onTap: () => Navigator.pushNamed(context, AppRoutes.profile),
                        child: const CircleAvatar(
                          backgroundColor: AppColors.primary100,
                          child: Icon(Icons.person, color: AppColors.primary600),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s4),
                  AppInput(
                    label: '',
                    hintText: 'Search kitchens, areas...',
                    controller: _searchController,
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty 
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 20),
                          onPressed: () {
                            _searchController.clear();
                            context.read<TiffinProviderListProvider>().searchProviders('');
                            setState(() {});
                          },
                        ) 
                      : null,
                    onChanged: (val) {
                      context.read<TiffinProviderListProvider>().searchProviders(val);
                      setState(() {});
                    },
                  ),
                ],
              ),
            ),

            // Filters Section
            SizedBox(
              height: 40,
              child: Consumer<TiffinProviderListProvider>(
                builder: (context, provider, _) {
                  return ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
                    children: [
                      // Area Chips
                      ..._areas.map((area) {
                        final isSelected = provider.selectedArea == area;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(area),
                            selected: isSelected,
                            onSelected: (val) => provider.filterByArea(val ? area : null),
                            selectedColor: AppColors.primary100,
                            checkmarkColor: AppColors.primary600,
                            labelStyle: AppTextStyles.xs.copyWith(
                              color: isSelected ? AppColors.primary600 : AppColors.neutral700,
                            ),
                          ),
                        );
                      }),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 40,
              child: Consumer<TiffinProviderListProvider>(
                builder: (context, provider, _) {
                  return ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
                    children: [
                      // Food Type Chips
                      ..._foodTypes.map((type) {
                        final isSelected = provider.selectedFoodType == type['value'];
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(type['label']!),
                            selected: isSelected,
                            onSelected: (val) => provider.filterByFoodType(val ? type['value'] : null),
                            selectedColor: AppColors.primary100,
                            checkmarkColor: AppColors.primary600,
                            labelStyle: AppTextStyles.xs.copyWith(
                              color: isSelected ? AppColors.primary600 : AppColors.neutral700,
                            ),
                          ),
                        );
                      }),
                      // Delivery Toggle
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: const Text('Delivery Available'),
                          selected: provider.deliveryOnly,
                          onSelected: provider.toggleDeliveryOnly,
                          selectedColor: AppColors.primary100,
                          checkmarkColor: AppColors.primary600,
                          labelStyle: AppTextStyles.xs.copyWith(
                            color: provider.deliveryOnly ? AppColors.primary600 : AppColors.neutral700,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            // Provider List Section
            Expanded(
              child: Consumer<TiffinProviderListProvider>(
                builder: (context, provider, _) {
                  if (provider.isLoading) {
                    return const AppInlineLoader();
                  }

                  if (provider.errorMessage != null) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(provider.errorMessage!, style: AppTextStyles.error),
                          const SizedBox(height: 16),
                          AppButton(
                            label: 'Retry',
                            onPressed: provider.retry,
                            size: AppButtonSize.sm,
                          ),
                        ],
                      ),
                    );
                  }

                  if (provider.filteredProviders.isEmpty) {
                    return AppEmptyState(
                      title: 'No providers found',
                      message: 'Try adjusting your filters or search query',
                      onAction: provider.clearFilters,
                      actionLabel: 'Clear All Filters',
                    );
                  }

                  return ListView.separated(
                    padding: const EdgeInsets.all(AppSpacing.s4),
                    physics: const BouncingScrollPhysics(),
                    itemCount: provider.filteredProviders.length,
                    separatorBuilder: (context, index) => const SizedBox(height: AppSpacing.s4),
                    itemBuilder: (context, index) {
                      final item = provider.filteredProviders[index];
                      return ProviderCard(
                        provider: item,
                        onTap: () {
                          Navigator.pushNamed(
                            context, 
                            AppRoutes.providerDetail,
                            arguments: item.id,
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomerBottomNav(currentIndex: 0),
    );
  }
}
