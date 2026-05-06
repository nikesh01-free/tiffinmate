import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../providers/weekly_menu_provider.dart';
import '../../widgets/buttons/app_button.dart';
import '../../widgets/cards/weekly_menu_day_card.dart';

class WeeklyMenuScreen extends StatefulWidget {
  const WeeklyMenuScreen({super.key});

  @override
  State<WeeklyMenuScreen> createState() => _WeeklyMenuScreenState();
}

class _WeeklyMenuScreenState extends State<WeeklyMenuScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<WeeklyMenuProvider>().loadWeeklyMenu();
    });
  }

  Future<bool> _onWillPop() async {
    final provider = context.read<WeeklyMenuProvider>();
    if (!provider.isDirty) return true;

    final discard = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Discard changes?'),
        content: const Text('You have unsaved weekly menu changes.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Keep Editing'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Discard'),
          ),
        ],
      ),
    );
    return discard ?? false;
  }

  Future<void> _handleSave() async {
    final provider = context.read<WeeklyMenuProvider>();
    final success = await provider.saveWeeklyMenu();

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Weekly menu saved successfully.'),
          backgroundColor: AppColors.success,
        ),
      );
    } else if (provider.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(provider.errorMessage!),
          backgroundColor: AppColors.error,
        ),
      );
      provider.clearError();
    }
  }

  void _handleReset(WeeklyMenuProvider provider) {
    provider.resetWeeklyMenu();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Weekly menu reset to default.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final nav = Navigator.of(context);
        final canLeave = await _onWillPop();
        if (canLeave) nav.pop();
      },
      child: Scaffold(
        backgroundColor: AppColors.neutral50,
        appBar: AppBar(
          title: const Text('Weekly Menu Planner'),
          actions: [
            Consumer<WeeklyMenuProvider>(
              builder: (_, provider, child) => IconButton(
                onPressed: provider.isLoading
                    ? null
                    : () => _handleReset(provider),
                icon: const Icon(Icons.refresh),
                tooltip: 'Reset to Default',
              ),
            ),
          ],
        ),
        body: Consumer<WeeklyMenuProvider>(
          builder: (context, provider, _) {
            // ── Loading (first load) ─────────────────────────────────
            if (provider.isLoading && provider.weeklyMenu == null) {
              return const Center(child: CircularProgressIndicator());
            }

            final menu = provider.weeklyMenu;
            if (menu == null) {
              return const Center(child: Text('No weekly menu found.'));
            }

            return Column(
              children: [
                // ── Scrollable content ───────────────────────────────
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.screenPadding,
                      AppSpacing.screenPadding,
                      AppSpacing.screenPadding,
                      24,
                    ),
                    children: [
                      // Header
                      Text('Subscription Menu Plan', style: AppTextStyles.h2),
                      const SizedBox(height: 4),
                      Text(
                        'Plan meals for subscription customers',
                        style: AppTextStyles.bodyM
                            .copyWith(color: AppColors.neutral500),
                      ),
                      const SizedBox(height: 8),

                      // Dirty indicator
                      if (provider.isDirty)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            children: [
                              const Icon(Icons.edit,
                                  size: 14, color: AppColors.warning),
                              const SizedBox(width: 4),
                              Text(
                                'Unsaved changes',
                                style: AppTextStyles.bodyS
                                    .copyWith(color: AppColors.warning),
                              ),
                            ],
                          ),
                        ),

                      // Week title
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: AppColors.primary50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.primary200),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.calendar_month,
                                color: AppColors.primary500, size: 20),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                menu.weekTitle,
                                style: AppTextStyles.h3
                                    .copyWith(color: AppColors.primary700),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Day cards
                      ...menu.days.map(
                        (day) => WeeklyMenuDayCard(
                          key: ValueKey(day.dayName),
                          day: day,
                          onChanged: (updated) {
                            provider.updateDayMenu(
                              dayName: updated.dayName,
                              isEnabled: updated.isEnabled,
                              lunchMenu: updated.lunchMenu,
                              dinnerMenu: updated.dinnerMenu,
                              specialItem: updated.specialItem ?? '',
                            );
                          },
                          onClear: () {
                            provider.updateDayMenu(
                              dayName: day.dayName,
                              isEnabled: day.isEnabled,
                              lunchMenu: '',
                              dinnerMenu: '',
                              specialItem: '',
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                // ── Bottom action bar ────────────────────────────────
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 12,
                        offset: const Offset(0, -4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          label: 'Reset',
                          type: AppButtonType.outline,
                          onPressed: provider.isLoading
                              ? null
                              : () => _handleReset(provider),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: AppButton(
                          label: 'Save Weekly Menu',
                          isLoading: provider.isLoading,
                          onPressed: _handleSave,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
