import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/installments/data/models/expected_revenue_model.dart';
import 'package:insta_soft_app/features/installments/presentation/view/helpers/installments_formatters.dart';

class ExpectedRevenueCard extends StatelessWidget {
  const ExpectedRevenueCard({super.key, required this.item});

  final ExpectedRevenueModel item;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      elevation: 1,
      shadowColor: AppColors.black.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        side: BorderSide(color: AppColors.greyLight.withValues(alpha: 0.7)),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              formatInstallmentMonthYear(item.month, item.year),
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w800,
                fontSize: AppFontSize.lg,
              ),
            ),
            SizedBox(height: AppSpacing.md),
            Text(
              AppStrings.expectedRevenueAmount,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.secondaryText,
                fontSize: AppFontSize.sm,
              ),
            ),
            SizedBox(height: AppSpacing.xs),
            Text(
              formatInstallmentMoney(item.expected),
              style: AppTextStyles.title.copyWith(
                color: AppColors.success,
                fontWeight: FontWeight.w800,
                fontSize: AppFontSize.xl,
              ),
            ),
            SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Icon(
                  Icons.receipt_long_outlined,
                  size: AppFontSize.lg,
                  color: AppColors.secondaryText,
                ),
                SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    '${AppStrings.installmentsCount}: ${item.installmentsCount}',
                    style: AppTextStyles.subtitle.copyWith(
                      color: AppColors.secondaryText,
                      fontWeight: FontWeight.w600,
                      fontSize: AppFontSize.sm,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
