import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/mock/mock_weekly_menus.dart';
import '../../core/mock/mock_tiffin_providers.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/date_formatter.dart';
import '../../models/weekly_menu_model.dart';
import '../../widgets/buttons/app_button.dart';
import '../../widgets/cards/weekly_menu_view_card.dart';

class WeeklyMenuViewScreen extends StatefulWidget {
  final String? providerId;
  final String? providerName;

  const WeeklyMenuViewScreen({super.key, this.providerId, this.providerName});

  @override
  State<WeeklyMenuViewScreen> createState() => _WeeklyMenuViewScreenState();
}

class _WeeklyMenuViewScreenState extends State<WeeklyMenuViewScreen> {
  WeeklyMenuModel? _weeklyMenu;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMenu();
  }

  Future<void> _loadMenu() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 400));
    if (widget.providerId != null) {
      _weeklyMenu = MockWeeklyMenus.getWeeklyMenuByProviderId(
        widget.providerId!,
      );
    }
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _contactProvider() async {
    if (widget.providerId == null) return;
    try {
      final p = MockTiffinProviders.providers.firstWhere(
        (p) => p.id == widget.providerId,
      );
      final String message =
          'Hi ${p.kitchenName}, I want to inquire about your weekly subscription menu.';
      final Uri url = Uri.parse(
        'https://wa.me/91${p.phone}?text=${Uri.encodeComponent(message)}',
      );
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Could not open WhatsApp. Contact option will be available soon.',
              ),
            ),
          );
        }
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Contact option will be available soon.'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.providerId == null ||
        widget.providerName == null ||
        widget.providerId!.isEmpty ||
        widget.providerName!.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Weekly Menu')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.s6),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 64,
                  color: AppColors.error,
                ),
                const SizedBox(height: AppSpacing.s4),
                Text(
                  'Provider information is missing. Please go back and try again.',
                  style: AppTextStyles.base,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.s4),
                AppButton(
                  label: 'Go Back',
                  onPressed: () => Navigator.pop(context),
                  size: AppButtonSize.sm,
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Weekly Menu')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _weeklyMenu == null
          ? _buildEmptyState()
          : _buildMenuContent(),
      bottomNavigationBar: _weeklyMenu == null ? null : _buildBottomActions(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s6),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.calendar_today_outlined,
              size: 64,
              color: AppColors.neutral400,
            ),
            const SizedBox(height: AppSpacing.s4),
            Text(
              'Weekly menu has not been updated yet.',
              style: AppTextStyles.lg.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.s2),
            Text(
              'Please check today’s menu or contact the provider.',
              style: AppTextStyles.sm.copyWith(color: AppColors.neutral500),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.s6),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppButton(
                  label: 'Contact Provider',
                  onPressed: _contactProvider,
                  variant: AppButtonVariant.outline,
                  size: AppButtonSize.sm,
                ),
                const SizedBox(width: AppSpacing.s3),
                AppButton(
                  label: 'Go Back',
                  onPressed: () => Navigator.pop(context),
                  size: AppButtonSize.sm,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuContent() {
    final wm = _weeklyMenu!;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.s4),
      children: [
        // Provider info banner
        Card(
          elevation: 0,
          color: AppColors.primary50,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.s3),
            side: const BorderSide(color: AppColors.primary200),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.s4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.providerName!,
                  style: AppTextStyles.lg.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Subscription meal plan',
                  style: AppTextStyles.xs.copyWith(
                    color: AppColors.neutral500,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppSpacing.s3),
                Text(
                  wm.weekTitle,
                  style: AppTextStyles.base.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppSpacing.s2),
                Row(
                  children: [
                    Icon(Icons.update, size: 14, color: AppColors.neutral500),
                    const SizedBox(width: 4),
                    Text(
                      'Last updated: ${AppDateFormatter.formatDate(wm.updatedAt)}',
                      style: AppTextStyles.xs.copyWith(
                        color: AppColors.neutral500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.s4),

        // 7 Days list
        ...wm.days.map((day) {
          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.s3),
            child: WeeklyMenuViewCard(
              dayName: day.dayName,
              lunchMenu: day.lunchMenu,
              dinnerMenu: day.dinnerMenu,
              specialItem: day.specialItem,
              isEnabled: day.isEnabled,
            ),
          );
        }),
        const SizedBox(height: 80), // extra padding for bottom actions
      ],
    );
  }

  Widget _buildBottomActions() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s4),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: AppButton(
              label: 'Contact Provider',
              onPressed: _contactProvider,
              variant: AppButtonVariant.outline,
              leadingIcon: Icons.message,
            ),
          ),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: AppButton(
              label: 'Subscribe Now',
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.subscriptionRequest,
                  arguments: {
                    'id': widget.providerId,
                    'name': widget.providerName,
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
