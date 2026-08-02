import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';

class InventoryCostTotalCard extends StatelessWidget {
  const InventoryCostTotalCard({
    super.key,
    required this.costSum,
    this.title,
  });

  final String costSum;
  final String? title;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primaryDark, AppColors.primary],
          begin: Alignment.centerRight,
          end: Alignment.centerLeft,
        ),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.25),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            child: Icon(
              Icons.account_balance_wallet_outlined,
              color: AppColors.white,
              size: 24,
            ),
          ),
          SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title ?? AppStrings.inventoryCostTotalLabel,
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.white.withValues(alpha: 0.85),
                    fontSize: AppFontSize.sm,
                  ),
                ),
                SizedBox(height: AppSpacing.xs),
                Text(
                  costSum,
                  style: AppTextStyles.title.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: AppFontSize.xxl,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
