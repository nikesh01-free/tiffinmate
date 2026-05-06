import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/weekly_menu_model.dart';
import '../inputs/app_input.dart';
import 'app_card.dart';

class WeeklyMenuDayCard extends StatefulWidget {
  final WeeklyMenuDayModel day;
  final Function(WeeklyMenuDayModel) onChanged;
  final VoidCallback onClear;

  const WeeklyMenuDayCard({
    super.key,
    required this.day,
    required this.onChanged,
    required this.onClear,
  });

  @override
  State<WeeklyMenuDayCard> createState() => _WeeklyMenuDayCardState();
}

class _WeeklyMenuDayCardState extends State<WeeklyMenuDayCard> {
  late TextEditingController _lunchController;
  late TextEditingController _dinnerController;
  late TextEditingController _specialController;

  @override
  void initState() {
    super.initState();
    _lunchController = TextEditingController(text: widget.day.lunchMenu);
    _dinnerController = TextEditingController(text: widget.day.dinnerMenu);
    _specialController =
        TextEditingController(text: widget.day.specialItem ?? '');
  }

  @override
  void didUpdateWidget(WeeklyMenuDayCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.day.dayName != widget.day.dayName) {
      // Day changed entirely — sync all controllers
      _lunchController.text = widget.day.lunchMenu;
      _dinnerController.text = widget.day.dinnerMenu;
      _specialController.text = widget.day.specialItem ?? '';
    } else {
      // Same day — only sync if text differs (e.g. after clear/reset)
      if (_lunchController.text != widget.day.lunchMenu) {
        _lunchController.text = widget.day.lunchMenu;
      }
      if (_dinnerController.text != widget.day.dinnerMenu) {
        _dinnerController.text = widget.day.dinnerMenu;
      }
      final incoming = widget.day.specialItem ?? '';
      if (_specialController.text != incoming) {
        _specialController.text = incoming;
      }
    }
  }

  @override
  void dispose() {
    _lunchController.dispose();
    _dinnerController.dispose();
    _specialController.dispose();
    super.dispose();
  }

  void _notifyChanged() {
    widget.onChanged(widget.day.copyWith(
      lunchMenu: _lunchController.text,
      dinnerMenu: _dinnerController.text,
      specialItem: _specialController.text,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Day header ──────────────────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(widget.day.dayName, style: AppTextStyles.h3),
                Row(
                  children: [
                    if (widget.day.isEnabled)
                      TextButton(
                        onPressed: widget.onClear,
                        child: Text(
                          'Clear',
                          style: TextStyle(
                            color: AppColors.error,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    Switch(
                      value: widget.day.isEnabled,
                      onChanged: (enabled) {
                        widget.onChanged(widget.day.copyWith(isEnabled: enabled));
                      },
                      activeThumbColor: AppColors.primary500,
                    ),
                  ],
                ),
              ],
            ),

            // ── Inputs (only when enabled) ───────────────────────────────
            if (widget.day.isEnabled) ...[
              const SizedBox(height: 12),
              AppInput(
                label: 'Lunch Menu',
                controller: _lunchController,
                hint: 'e.g. Roti, Dal, Paneer, Rice',
                maxLines: 2,
                onChanged: (_) => _notifyChanged(),
              ),
              const SizedBox(height: 12),
              AppInput(
                label: 'Dinner Menu',
                controller: _dinnerController,
                hint: 'e.g. Khichdi, Kadhi, Rotlo',
                maxLines: 2,
                onChanged: (_) => _notifyChanged(),
              ),
              const SizedBox(height: 12),
              AppInput(
                label: 'Special Item (Optional)',
                controller: _specialController,
                hint: 'e.g. Sweet, Fruit, Special Curry',
                maxLines: 1,
                onChanged: (_) => _notifyChanged(),
              ),
            ] else
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Day is disabled — no menu will be shown to customers.',
                  style: AppTextStyles.bodyS
                      .copyWith(color: AppColors.neutral400),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
