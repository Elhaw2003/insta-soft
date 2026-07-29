import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/features/stores/data/models/inventory_item_model.dart';

class InventoryDatedSummaryTile extends StatelessWidget {
  const InventoryDatedSummaryTile({super.key, required this.item});

  final InventoryItemModel item;

  Color get _badgeColor {
    if (item.qty < 0) return AppColors.error;
    if (item.qty == 0) return AppColors.secondaryText;
    return AppColors.primary;
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      elevation: 0.5,
      shadowColor: AppColors.black.withValues(alpha: 0.05),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        side: BorderSide(color: AppColors.greyLight.withValues(alpha: 0.8)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                item.name,
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.primaryDark,
                  fontWeight: FontWeight.w700,
                  fontSize: AppFontSize.sm,
                ),
              ),
            ),
            SizedBox(width: AppSpacing.sm),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: 3,
              ),
              decoration: BoxDecoration(
                color: _badgeColor,
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Text(
                _formatNum(item.qty),
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: AppFontSize.sm,
                ),
              ),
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
