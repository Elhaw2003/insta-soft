import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_profit_response_model.dart';
import 'package:insta_soft_app/features/installments/presentation/view/helpers/installments_formatters.dart';

class InstallmentProfitSummary extends StatelessWidget {
  const InstallmentProfitSummary({super.key, required this.totals});

  final InstallmentProfitTotalsModel totals;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      elevation: 1.5,
      shadowColor: AppColors.black.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              AppColors.success.withValues(alpha: 0.12),
              AppColors.white,
            ],
          ),
        ),
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Row(
          children: [
            Container(
              width: AppSpacing.massive,
              height: AppSpacing.massive,
              decoration: BoxDecoration(
                color: AppColors.success.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Icon(
                Icons.trending_up_rounded,
                color: AppColors.success,
                size: AppFontSize.xxl,
              ),
            ),
            SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.totalProfit,
                    style: AppTextStyles.subtitle.copyWith(
                      color: AppColors.secondaryText,
                      fontWeight: FontWeight.w600,
                      fontSize: AppFontSize.sm,
                    ),
                  ),
                  SizedBox(height: AppSpacing.xs),
                  Text(
                    formatInstallmentMoney(totals.profitSum),
                    style: AppTextStyles.title.copyWith(
                      color: AppColors.success,
                      fontWeight: FontWeight.w800,
                      fontSize: AppFontSize.xxl,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
