import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_statements_response_model.dart';
import 'package:insta_soft_app/features/installments/presentation/view/helpers/installments_formatters.dart';

class InstallmentStatementsSummarySection extends StatelessWidget {
  const InstallmentStatementsSummarySection({super.key, required this.totals});

  final InstallmentStatementsTotalsModel totals;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _SummaryCard(
            label: AppStrings.contractsCount,
            value: '${totals.contractsCount}',
          ),
        ),
        SizedBox(width: AppSpacing.sm),
        Expanded(
          child: _SummaryCard(
            label: AppStrings.totalPaid,
            value: formatInstallmentMoney(totals.paidTotalSum),
          ),
        ),
        SizedBox(width: AppSpacing.sm),
        Expanded(
          child: _SummaryCard(
            label: AppStrings.totalBalanceDue,
            value: formatInstallmentMoney(totals.balanceDueSum),
            emphasize: true,
          ),
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: emphasize ? AppColors.primaryLight : AppColors.white,
      elevation: 0,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: AppColors.greyLight.withValues(alpha: 0.8)),
        ),
        child: Column(
          children: [
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.secondaryText,
                fontSize: AppFontSize.sm,
              ),
            ),
            SizedBox(height: AppSpacing.xs),
            Text(
              value,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.subtitle.copyWith(
                color: emphasize ? AppColors.error : AppColors.primaryDark,
                fontWeight: FontWeight.w800,
                fontSize: AppFontSize.md,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
