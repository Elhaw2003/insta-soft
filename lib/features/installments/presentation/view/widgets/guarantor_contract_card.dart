import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/installments/data/models/guarantor_contract_model.dart';
import 'package:insta_soft_app/features/installments/presentation/view/helpers/installments_formatters.dart';

class GuarantorContractCard extends StatelessWidget {
  const GuarantorContractCard({super.key, required this.contract});

  final GuarantorContractModel contract;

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
              contract.customerName,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w800,
                fontSize: AppFontSize.lg,
              ),
            ),
            SizedBox(height: AppSpacing.xs),
            Text(
              '${AppStrings.contractNumberPrefix}${contract.contractId}',
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.secondaryText,
                fontSize: AppFontSize.sm,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: AppSpacing.md),
            _InfoRow(
              label: AppStrings.finalAmount,
              value: formatInstallmentMoney(contract.finalAmount),
            ),
            SizedBox(height: AppSpacing.xs),
            _InfoRow(
              label: AppStrings.paidTotal,
              value: formatInstallmentMoney(contract.paidTotal),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.balanceDue,
              value: formatInstallmentMoney(contract.balanceDue),
              emphasize: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.secondaryText,
              fontSize: AppFontSize.sm,
              fontWeight: emphasize ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: AppTextStyles.subtitle.copyWith(
              color: emphasize ? AppColors.primary : AppColors.primaryDark,
              fontWeight: emphasize ? FontWeight.w800 : FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
