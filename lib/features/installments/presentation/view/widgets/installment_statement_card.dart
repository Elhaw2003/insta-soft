import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_statement_model.dart';
import 'package:insta_soft_app/features/installments/presentation/view/helpers/installments_formatters.dart';

class InstallmentStatementCard extends StatelessWidget {
  const InstallmentStatementCard({super.key, required this.statement});

  final InstallmentStatementModel statement;

  @override
  Widget build(BuildContext context) {
    final statusColor = _statusColor(statement.status);
    final statusLabel = statement.statusLabel.isNotEmpty
        ? statement.statusLabel
        : _statusLabel(statement.status);
    final progress = statement.progress;
    final progressPercent = (progress * 100).round();

    return Material(
      color: AppColors.white,
      elevation: 0,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: Container(
        padding: EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
            color: AppColors.greyLight.withValues(alpha: 0.75),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        statement.customerName,
                        style: AppTextStyles.subtitle.copyWith(
                          color: AppColors.primaryDark,
                          fontWeight: FontWeight.w800,
                          fontSize: AppFontSize.lg,
                        ),
                      ),
                      SizedBox(height: AppSpacing.xs),
                      Text(
                        '${AppStrings.contractNumberPrefix}${statement.contractId}',
                        style: AppTextStyles.subtitle.copyWith(
                          color: AppColors.secondaryText,
                          fontSize: AppFontSize.sm,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.sm),
                _StatusBadge(label: statusLabel, color: statusColor),
              ],
            ),
            SizedBox(height: AppSpacing.md),
            _FinanceRow(
              label: AppStrings.finalAmount,
              value: formatInstallmentMoney(statement.finalAmount),
              secondary: true,
            ),
            SizedBox(height: AppSpacing.xs),
            _FinanceRow(
              label: AppStrings.downPayment,
              value: formatInstallmentMoney(statement.downPayment),
            ),
            SizedBox(height: AppSpacing.xs),
            _FinanceRow(
              label: AppStrings.remainingAmount,
              value: formatInstallmentMoney(statement.remainingAmount),
            ),
            SizedBox(height: AppSpacing.xs),
            _FinanceRow(
              label: AppStrings.paidTotal,
              value: formatInstallmentMoney(statement.paidTotal),
              secondary: true,
            ),
            SizedBox(height: AppSpacing.sm),
            _FinanceRow(
              label: AppStrings.balanceDue,
              value: formatInstallmentMoney(statement.balanceDue),
              emphasize: true,
            ),
            SizedBox(height: AppSpacing.md),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.circle),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: AppColors.greyLight.withValues(alpha: 0.7),
                valueColor: AlwaysStoppedAnimation<Color>(
                  progress >= 1 ? AppColors.success : AppColors.primary,
                ),
              ),
            ),
            SizedBox(height: AppSpacing.xs),
            Text(
              '$progressPercent%',
              textAlign: TextAlign.center,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.secondaryText,
                fontWeight: FontWeight.w700,
                fontSize: AppFontSize.sm,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _statusColor(int status) {
    switch (status) {
      case 0:
        return AppColors.primary;
      case 1:
        return const Color(0xFFEF6C00);
      case 2:
        return AppColors.success;
      default:
        return AppColors.primaryDark;
    }
  }

  String _statusLabel(int status) {
    switch (status) {
      case 0:
        return AppStrings.statementStatusNew;
      case 1:
        return AppStrings.statementStatusInProgress;
      case 2:
        return AppStrings.statementStatusCompleted;
      default:
        return AppStrings.statementStatusUnknown;
    }
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.label, required this.color});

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

class _FinanceRow extends StatelessWidget {
  const _FinanceRow({
    required this.label,
    required this.value,
    this.secondary = false,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final bool secondary;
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
              color: emphasize
                  ? AppColors.error
                  : secondary
                  ? AppColors.secondaryText
                  : AppColors.primaryDark,
              fontWeight: emphasize ? FontWeight.w800 : FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
