import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/stores/data/models/inventory_cost_item_model.dart';

class InventoryDatedCostItemCard extends StatelessWidget {
  const InventoryDatedCostItemCard({super.key, required this.item});

  final InventoryCostItemModel item;

  Color get _badgeColor {
    if (item.totalCost < 0) return AppColors.error;
    if (item.totalCost == 0) return AppColors.secondaryText;
    return AppColors.success;
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      elevation: 1.5,
      shadowColor: AppColors.black.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  width: AppSpacing.xxxl + AppSpacing.sm,
                  height: AppSpacing.xxxl + AppSpacing.sm,
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  child: Icon(
                    Icons.inventory_2_outlined,
                    color: AppColors.primary,
                    size: 22,
                  ),
                ),
                SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        style: AppTextStyles.subtitle.copyWith(
                          color: AppColors.primaryDark,
                          fontWeight: FontWeight.w800,
                          fontSize: AppFontSize.md,
                        ),
                      ),
                      SizedBox(height: AppSpacing.xs),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        child: Text(
                          item.itemCode,
                          style: AppTextStyles.subtitle.copyWith(
                            color: AppColors.primary,
                            fontSize: AppFontSize.xs,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.md),
            Divider(
              color: AppColors.greyLight.withValues(alpha: 0.6),
              height: 1,
            ),
            SizedBox(height: AppSpacing.md),
            // Body
            Row(
              children: [
                _InfoChip(label: AppStrings.unitLabel, value: item.unit),
                SizedBox(width: AppSpacing.sm),
                _InfoChip(
                  label: AppStrings.quantityLabel,
                  value: _formatNum(item.qty),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.md),
            // Footer
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.unitCostLabel,
                        style: AppTextStyles.subtitle.copyWith(
                          color: AppColors.secondaryText,
                          fontSize: AppFontSize.xs,
                        ),
                      ),
                      SizedBox(height: AppSpacing.xs),
                      Text(
                        _formatNum(item.unitCost),
                        style: AppTextStyles.subtitle.copyWith(
                          color: AppColors.primaryDark,
                          fontWeight: FontWeight.w700,
                          fontSize: AppFontSize.sm,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: _badgeColor,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        AppStrings.totalCostLabel,
                        style: AppTextStyles.subtitle.copyWith(
                          color: AppColors.white.withValues(alpha: 0.85),
                          fontSize: AppFontSize.xs,
                        ),
                      ),
                      Text(
                        _formatNum(item.totalCost),
                        style: AppTextStyles.title.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: AppFontSize.lg,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatNum(num value) {
    if (value % 1 == 0) return value.toInt().toString();
    return value.toStringAsFixed(2);
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.greyLight.withValues(alpha: 0.7)),
      ),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: '$label: ',
              style: TextStyle(
                color: AppColors.secondaryText,
                fontSize: AppFontSize.xs,
                fontFamily: AppTextStyles.subtitle.fontFamily,
              ),
            ),
            TextSpan(
              text: value,
              style: TextStyle(
                color: AppColors.primaryDark,
                fontSize: AppFontSize.xs,
                fontWeight: FontWeight.w700,
                fontFamily: AppTextStyles.subtitle.fontFamily,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
