import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/installments/data/models/due_installment_model.dart';
import 'package:insta_soft_app/features/installments/presentation/view/helpers/installments_formatters.dart';

class DueInstallmentCard extends StatelessWidget {
  const DueInstallmentCard({super.key, required this.installment});

  final DueInstallmentModel installment;

  @override
  Widget build(BuildContext context) {
    final statusColor = _statusColor(installment.status);
    final progress = installment.progress;
    final progressLabel = installment.remaining == installment.amount
        ? AppStrings.notPaidYet
        : '${AppStrings.paidProgressPrefix} ${(progress * 100).round()}%';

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
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    installment.customerName,
                    style: AppTextStyles.subtitle.copyWith(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.w700,
                      fontSize: AppFontSize.lg,
                    ),
                  ),
                ),
                SizedBox(width: AppSpacing.sm),
                _StatusChip(label: installment.statusLabel, color: statusColor),
              ],
            ),
            SizedBox(height: AppSpacing.xs),
            Text(
              '${AppStrings.contractNumberPrefix}${installment.contractId} • ${AppStrings.installmentNumberPrefix}${installment.installmentNumber}',
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.secondaryText,
                fontSize: AppFontSize.sm,
              ),
            ),
            SizedBox(height: AppSpacing.md),
            Text(
              AppStrings.dueDateLabel,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.secondaryText,
                fontSize: AppFontSize.sm,
              ),
            ),
            SizedBox(height: AppSpacing.xs),
            Text(
              formatInstallmentApiDate(installment.dueDate),
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: _AmountColumn(
                    label: AppStrings.installmentAmount,
                    value: formatInstallmentMoney(installment.amount),
                  ),
                ),
                Expanded(
                  child: _AmountColumn(
                    label: AppStrings.remainingAmount,
                    value: formatInstallmentMoney(installment.remaining),
                    alignEnd: true,
                    valueColor: AppColors.error,
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.circle),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: AppColors.greyLight.withValues(
                        alpha: 0.7,
                      ),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        progress <= 0 ? AppColors.error : AppColors.success,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: AppSpacing.md),
                Text(
                  progressLabel,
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

  Color _statusColor(int status) {
    switch (status) {
      case 0:
        return AppColors.error;
      case 1:
        return AppColors.primary;
      default:
        return AppColors.primaryDark;
    }
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.label, required this.color});

  final String label;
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
        label,
        style: AppTextStyles.subtitle.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
          fontSize: AppFontSize.sm,
        ),
      ),
    );
  }
}

class _AmountColumn extends StatelessWidget {
  const _AmountColumn({
    required this.label,
    required this.value,
    this.alignEnd = false,
    this.valueColor,
  });

  final String label;
  final String value;
  final bool alignEnd;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final align = alignEnd ? TextAlign.end : TextAlign.start;
    return Column(
      crossAxisAlignment: alignEnd
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Text(
          label,
          textAlign: align,
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.secondaryText,
            fontSize: AppFontSize.sm,
          ),
        ),
        SizedBox(height: AppSpacing.xs),
        Text(
          value,
          textAlign: align,
          style: AppTextStyles.subtitle.copyWith(
            color: valueColor ?? AppColors.primaryDark,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
