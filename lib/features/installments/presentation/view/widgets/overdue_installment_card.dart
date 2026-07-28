import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/installments/data/models/overdue_installment_model.dart';
import 'package:insta_soft_app/features/installments/presentation/view/helpers/installments_formatters.dart';

class OverdueInstallmentCard extends StatelessWidget {
  const OverdueInstallmentCard({super.key, required this.installment});

  final OverdueInstallmentModel installment;

  @override
  Widget build(BuildContext context) {
    final daysColor = _daysOverdueColor(installment.daysOverdue);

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
              installment.customerName,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w800,
                fontSize: AppFontSize.lg,
              ),
            ),
            SizedBox(height: AppSpacing.xs),
            Text(
              '${AppStrings.contractNumberPrefix}${installment.contractId}',
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.secondaryText,
                fontSize: AppFontSize.sm,
              ),
            ),
            SizedBox(height: AppSpacing.md),
            _InfoRow(
              label: AppStrings.installmentNumberLabel,
              value:
                  '${AppStrings.installmentNumberPrefix}${installment.installmentNumber}',
            ),
            SizedBox(height: AppSpacing.xs),
            _InfoRow(
              label: AppStrings.dueDateLabel,
              value: formatInstallmentApiDate(installment.dueDate),
            ),
            SizedBox(height: AppSpacing.xs),
            _InfoRow(
              label: AppStrings.installmentAmount,
              value: formatInstallmentMoney(installment.amount),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.remainingAmount,
              value: formatInstallmentMoney(installment.remainingAmount),
              emphasize: true,
            ),
            SizedBox(height: AppSpacing.md),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: _DaysOverdueBadge(
                days: installment.daysOverdue,
                color: daysColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _daysOverdueColor(int days) {
    if (days <= 30) return const Color(0xFFEF6C00);
    if (days <= 90) return const Color(0xFFE65100);
    return AppColors.error;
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

class _DaysOverdueBadge extends StatelessWidget {
  const _DaysOverdueBadge({required this.days, required this.color});

  final int days;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Text(
        '$days ${AppStrings.daysOverdueUnit}',
        style: AppTextStyles.subtitle.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
          fontSize: AppFontSize.sm,
        ),
      ),
    );
  }
}
