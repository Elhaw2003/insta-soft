import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_icon_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/stores/data/models/inventory_item_model.dart';

class InventoryItemCard extends StatelessWidget {
  const InventoryItemCard({super.key, required this.item});

  final InventoryItemModel item;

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
        child: Row(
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
                size: AppIconSize.lg,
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
                  Text(
                    '${AppStrings.itemCodeLabel}: ${item.itemCode}',
                    style: AppTextStyles.subtitle.copyWith(
                      color: AppColors.secondaryText,
                      fontSize: AppFontSize.sm,
                    ),
                  ),
                  SizedBox(height: AppSpacing.xs),
                  Text(
                    '${AppStrings.unitLabel}: ${item.unit}',
                    style: AppTextStyles.subtitle.copyWith(
                      color: AppColors.secondaryText,
                      fontSize: AppFontSize.sm,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: AppSpacing.sm),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  _formatQty(item.qty),
                  style: AppTextStyles.title.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w800,
                    fontSize: AppFontSize.xl,
                  ),
                ),
                SizedBox(height: AppSpacing.xs),
                Text(
                  item.unit,
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.secondaryText,
                    fontSize: AppFontSize.sm,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatQty(num value) {
    if (value % 1 == 0) return value.toInt().toString();
    return value.toStringAsFixed(2);
  }
}
