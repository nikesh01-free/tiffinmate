import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/mock/mock_tiffin_providers.dart';
import '../../core/mock/mock_menus.dart';
import '../../core/mock/mock_weekly_menus.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/tiffin_provider_model.dart';
import '../../models/menu_model.dart';
import '../../models/weekly_menu_model.dart';
import '../../widgets/buttons/app_button.dart';
import '../../widgets/status/status_chip.dart';
import '../../widgets/loaders/app_inline_loader.dart';

class ProviderDetailScreen extends StatefulWidget {
  final String providerId;

  const ProviderDetailScreen({super.key, required this.providerId});

  @override
  State<ProviderDetailScreen> createState() => _ProviderDetailScreenState();
}

class _ProviderDetailScreenState extends State<ProviderDetailScreen> {
  TiffinProviderModel? _provider;
  MenuModel? _menu;
  WeeklyMenuModel? _weeklyMenu;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    
    // Simulate loading
    await Future.delayed(const Duration(milliseconds: 500));
    
    try {
      _provider = MockTiffinProviders.providers.firstWhere((p) => p.id == widget.providerId);
      _menu = MockMenus.getMenuByProviderId(widget.providerId);
      _weeklyMenu = MockWeeklyMenus.getWeeklyMenuByProviderId(widget.providerId);
    } catch (e) {
      _provider = null;
      _weeklyMenu = null;
    }
    
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _makeCall(String phone) async {
    final Uri url = Uri.parse('tel:$phone');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  Future<void> _openWhatsApp(String phone, String kitchenName) async {
    final String message = 'Hi $kitchenName, I found your kitchen on TiffinMate and want to inquire about your services.';
    final Uri url = Uri.parse('https://wa.me/91$phone?text=${Uri.encodeComponent(message)}');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: AppInlineLoader());
    }

    if (_provider == null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: AppColors.error),
              const SizedBox(height: 16),
              Text('Provider Not Found', style: AppTextStyles.lg),
              const SizedBox(height: 8),
              AppButton(
                label: 'Go Back',
                onPressed: () => Navigator.pop(context),
                size: AppButtonSize.sm,
              ),
            ],
          ),
        ),
      );
    }

    final p = _provider!;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Header with Image
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'kitchen_${p.id}',
                child: Image.network(
                  p.profileImageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: AppColors.neutral200,
                    child: const Icon(Icons.restaurant, size: 64, color: AppColors.neutral400),
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.s4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and Rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(p.kitchenName, style: AppTextStyles.heading3xl),
                            Text('By ${p.ownerName}', style: AppTextStyles.sm.copyWith(color: AppColors.neutral500)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.amber.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.star, color: Colors.amber, size: 18),
                            const SizedBox(width: 4),
                            Text('${p.rating} (${p.totalReviews})', style: AppTextStyles.sm.copyWith(fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s4),

                  // Location and Food Type
                  Row(
                    children: [
                      StatusChip.foodType(p.foodType),
                      const SizedBox(width: 8),
                      Icon(Icons.location_on_outlined, size: 16, color: AppColors.neutral500),
                      const SizedBox(width: 4),
                      Text(p.area, style: AppTextStyles.sm),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s4),

                  // Contact Buttons
                  Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          label: 'Call',
                          onPressed: () => _makeCall(p.phone),
                          leadingIcon: Icons.phone,
                          variant: AppButtonVariant.outline,
                          size: AppButtonSize.sm,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: AppButton(
                          label: 'WhatsApp',
                          onPressed: () => _openWhatsApp(p.phone, p.kitchenName),
                          leadingIcon: Icons.message,
                          variant: AppButtonVariant.outline,
                          size: AppButtonSize.sm,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s6),

                  // Pricing Section
                  Text('Pricing', style: AppTextStyles.lg.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: AppSpacing.s2),
                  _PriceRow(label: 'Lunch Tiffin', price: p.lunchPrice),
                  _PriceRow(label: 'Dinner Tiffin', price: p.dinnerPrice),
                  _PriceRow(label: 'Monthly (Both)', price: p.monthlyPrice),
                  const SizedBox(height: AppSpacing.s6),

                  // Menu Section
                  Text('Today\'s Menu', style: AppTextStyles.lg.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: AppSpacing.s3),
                  _buildMenuSection(),
                  const SizedBox(height: AppSpacing.s6),

                  // Weekly Menu Section
                  Text('Weekly Subscription Menu', style: AppTextStyles.lg.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: AppSpacing.s3),
                  _buildWeeklyMenuSection(),
                  const SizedBox(height: AppSpacing.s6),

                  // Delivery Section
                  Text('Delivery Details', style: AppTextStyles.lg.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: AppSpacing.s2),
                  Text(
                    p.deliveryAvailable 
                      ? 'Delivery available in: ${p.deliveryAreas.join(", ")}' 
                      : 'Self-pickup only from kitchen.',
                    style: AppTextStyles.sm,
                  ),
                  const SizedBox(height: AppSpacing.s4),
                  Text('Full Address', style: AppTextStyles.sm.copyWith(fontWeight: FontWeight.bold)),
                  Text(p.address, style: AppTextStyles.sm),
                  
                  const SizedBox(height: 100), // Space for bottom buttons
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(AppSpacing.s4),
        decoration: BoxDecoration(
          color: AppColors.white,
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, -5)),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: AppButton(
                label: 'Request Trial',
                onPressed: p.isAcceptingTrialOrders 
                    ? () => Navigator.pushNamed(context, AppRoutes.trialOrder, arguments: {'id': p.id, 'name': p.kitchenName})
                    : null,
                variant: AppButtonVariant.outline,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppButton(
                label: 'Subscribe',
                onPressed: p.isAcceptingSubscriptions 
                    ? () => Navigator.pushNamed(context, AppRoutes.subscriptionRequest, arguments: {'id': p.id, 'name': p.kitchenName})
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuSection() {
    if (_menu == null) {
      return Container(
        padding: const EdgeInsets.all(AppSpacing.s4),
        decoration: BoxDecoration(
          color: AppColors.neutral100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Text('Today\'s menu has not been updated yet.', textAlign: TextAlign.center),
      );
    }

    return Column(
      children: [
        if (_menu!.lunchMenu.isNotEmpty) _MenuCard(title: 'Lunch', menu: _menu!.lunchMenu),
        if (_menu!.dinnerMenu.isNotEmpty) ...[
          const SizedBox(height: 8),
          _MenuCard(title: 'Dinner', menu: _menu!.dinnerMenu),
        ],
        if (_menu!.specialItem != null) ...[
          const SizedBox(height: 8),
          _MenuCard(title: 'Special', menu: _menu!.specialItem!, isSpecial: true),
        ],
      ],
    );
  }

  Widget _buildWeeklyMenuSection() {
    final p = _provider!;
    if (_weeklyMenu == null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.s4),
        decoration: BoxDecoration(
          color: AppColors.neutral100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Text(
          'Weekly menu has not been updated yet.',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.neutral500),
        ),
      );
    }

    final enabledDays = _weeklyMenu!.days.where((day) => day.isEnabled).take(2).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...enabledDays.map((day) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.s3),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.neutral200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        day.dayName,
                        style: AppTextStyles.sm.copyWith(fontWeight: FontWeight.bold, color: AppColors.primary700),
                      ),
                      const StatusChip(
                        label: 'LUNCH + DINNER',
                        color: AppColors.success,
                        backgroundColor: AppColors.successLight,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Lunch: ${day.lunchMenu}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.xs.copyWith(color: AppColors.neutral600),
                  ),
                  Text(
                    'Dinner: ${day.dinnerMenu}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.xs.copyWith(color: AppColors.neutral600),
                  ),
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: AppButton(
            label: 'View Full Weekly Menu',
            onPressed: () {
              Navigator.pushNamed(
                context,
                AppRoutes.weeklyMenuView,
                arguments: {
                  'providerId': p.id,
                  'providerName': p.kitchenName,
                },
              );
            },
            variant: AppButtonVariant.outline,
            size: AppButtonSize.sm,
            leadingIcon: Icons.calendar_month,
          ),
        ),
      ],
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final double price;

  const _PriceRow({required this.label, required this.price});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.base),
          Text('₹${price.toInt()}', style: AppTextStyles.lg.copyWith(fontWeight: FontWeight.bold, color: AppColors.primary600)),
        ],
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final String title;
  final String menu;
  final bool isSpecial;

  const _MenuCard({required this.title, required this.menu, this.isSpecial = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.s4),
      decoration: BoxDecoration(
        color: isSpecial ? AppColors.successLight.withValues(alpha: 0.3) : AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isSpecial ? AppColors.success : AppColors.neutral200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.xs.copyWith(fontWeight: FontWeight.bold, color: isSpecial ? AppColors.success : AppColors.neutral500)),
          const SizedBox(height: 4),
          Text(menu, style: AppTextStyles.sm),
        ],
      ),
    );
  }
}
