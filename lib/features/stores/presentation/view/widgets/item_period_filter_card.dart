import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/customers/presentation/view/widgets/customer_period_selector_widget.dart';

class ItemPeriodFilterCard extends StatefulWidget {
  const ItemPeriodFilterCard({
    super.key,
    required this.period,
    required this.dateFrom,
    required this.dateTo,
    required this.isSubmitting,
    required this.onPeriodSelected,
    required this.onCustomRangeSelected,
    required this.onSubmit,
  });

  final int period;
  final String? dateFrom;
  final String? dateTo;
  final bool isSubmitting;
  final ValueChanged<int> onPeriodSelected;
  final void Function(String dateFrom, String dateTo) onCustomRangeSelected;
  final VoidCallback onSubmit;

  @override
  State<ItemPeriodFilterCard> createState() => _ItemPeriodFilterCardState();
}

class _ItemPeriodFilterCardState extends State<ItemPeriodFilterCard> {
  bool _buttonPressed = false;

  @override
  void didUpdateWidget(covariant ItemPeriodFilterCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isSubmitting && !widget.isSubmitting && _buttonPressed) {
      setState(() => _buttonPressed = false);
    }
  }

  void _handleSubmit() {
    setState(() => _buttonPressed = true);
    widget.onSubmit();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      elevation: 2,
      shadowColor: AppColors.black.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: Icon(Icons.tune_rounded, color: AppColors.primary),
                ),
                SizedBox(width: AppSpacing.md),
                Text(
                  AppStrings.reportFilters,
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.primaryDark,
                    fontWeight: FontWeight.w800,
                    fontSize: AppFontSize.lg,
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.lg),
            CustomerPeriodSelectorWidget(
              period: widget.period,
              dateFrom: widget.dateFrom,
              dateTo: widget.dateTo,
              onPeriodSelected: widget.onPeriodSelected,
              onCustomRangeSelected: widget.onCustomRangeSelected,
            ),
            SizedBox(height: AppSpacing.lg),
            CustomButtonWidget(
              title: AppStrings.showReport,
              isLoading: _buttonPressed && widget.isSubmitting,
              onPressed: _handleSubmit,
            ),
          ],
        ),
      ),
    );
  }
}
