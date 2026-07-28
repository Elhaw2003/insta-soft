import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/installments/data/models/due_installments_response_model.dart';
import 'package:insta_soft_app/features/installments/presentation/view/helpers/installments_formatters.dart';

class DueInstallmentsSummary extends StatelessWidget {
  const DueInstallmentsSummary({super.key, required this.totals});

  final DueInstallmentsTotalsModel totals;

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
          children: [
            Text(
              AppStrings.amountToCollect,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.secondaryText,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: AppSpacing.xs),
            Text(
              formatInstallmentMoney(totals.remainingSum),
              textAlign: TextAlign.center,
              style: AppTextStyles.title.copyWith(
                color: AppColors.primaryDark,
                fontSize: AppFontSize.xxl,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: AppSpacing.lg),
            Divider(color: AppColors.greyLight.withValues(alpha: 0.8)),
            SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: _MetricColumn(
                    label: AppStrings.installmentsCount,
                    value: '${totals.installmentsCount}',
                  ),
                ),
                Container(
                  width: 1,
                  height: AppSpacing.xxxl,
                  color: AppColors.greyLight.withValues(alpha: 0.8),
                ),
                Expanded(
                  child: _MetricColumn(
                    label: AppStrings.installmentsAmountSum,
                    value: formatInstallmentMoney(totals.amountSum),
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

class _MetricColumn extends StatelessWidget {
  const _MetricColumn({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          textAlign: TextAlign.center,
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.secondaryText,
            fontSize: AppFontSize.sm,
          ),
        ),
        SizedBox(height: AppSpacing.xs),
        Text(
          value,
          textAlign: TextAlign.center,
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
