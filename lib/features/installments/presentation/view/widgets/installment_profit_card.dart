import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_profit_model.dart';
import 'package:insta_soft_app/features/installments/presentation/view/helpers/installments_formatters.dart';

class InstallmentProfitCard extends StatelessWidget {
  const InstallmentProfitCard({super.key, required this.item});

  final InstallmentProfitModel item;

  @override
  Widget build(BuildContext context) {
    final trimmedName = item.customerName.trim();
    final initial = trimmedName.isNotEmpty
        ? String.fromCharCode(trimmedName.runes.first)
        : '#';

    return Material(
      color: AppColors.white,
      elevation: 1.5,
      shadowColor: AppColors.black.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(width: 5, color: AppColors.success),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: AppSpacing.lg,
                          backgroundColor: AppColors.success.withValues(
                            alpha: 0.12,
                          ),
                          child: Text(
                            initial,
                            style: AppTextStyles.subtitle.copyWith(
                              color: AppColors.success,
                              fontWeight: FontWeight.w800,
                              fontSize: AppFontSize.lg,
                            ),
                          ),
                        ),
                        SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.customerName,
                                style: AppTextStyles.subtitle.copyWith(
                                  color: AppColors.primaryDark,
                                  fontWeight: FontWeight.w800,
                                  fontSize: AppFontSize.lg,
                                ),
                              ),
                              SizedBox(height: AppSpacing.xs),
                              Text(
                                '${AppStrings.contractNumberPrefix}${item.id}',
                                style: AppTextStyles.subtitle.copyWith(
                                  color: AppColors.secondaryText,
                                  fontSize: AppFontSize.sm,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: AppSpacing.md),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.md,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.success.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              AppStrings.profit,
                              style: AppTextStyles.subtitle.copyWith(
                                color: AppColors.primaryDark,
                                fontWeight: FontWeight.w700,
                                fontSize: AppFontSize.sm,
                              ),
                            ),
                          ),
                          Text(
                            formatInstallmentMoney(item.profit),
                            style: AppTextStyles.subtitle.copyWith(
                              color: AppColors.success,
                              fontWeight: FontWeight.w800,
                              fontSize: AppFontSize.lg,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: AppSpacing.md),
                    Row(
                      children: [
                        Expanded(
                          child: _MetricTile(
                            label: AppStrings.totalAmount,
                            value: formatInstallmentMoney(item.totalAmount),
                          ),
                        ),
                        SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: _MetricTile(
                            label: AppStrings.finalAmount,
                            value: formatInstallmentMoney(item.finalAmount),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: AppSpacing.md),
                    Text(
                      AppStrings.interestInfo,
                      style: AppTextStyles.subtitle.copyWith(
                        color: AppColors.secondaryText,
                        fontWeight: FontWeight.w700,
                        fontSize: AppFontSize.sm,
                      ),
                    ),
                    SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        _Chip(
                          label: item.interestTypeLabel,
                          color: AppColors.primaryDark,
                        ),
                        SizedBox(width: AppSpacing.sm),
                        _Chip(
                          label: _interestValueLabel(item),
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _interestValueLabel(InstallmentProfitModel item) {
    if (item.interestType == 0) {
      return '${item.interestValue}%';
    }
    return formatInstallmentMoney(item.interestValue);
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.secondaryText,
              fontSize: AppFontSize.sm,
            ),
          ),
          SizedBox(height: AppSpacing.xs),
          Text(
            value,
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.primaryDark,
              fontWeight: FontWeight.w700,
              fontSize: AppFontSize.sm,
            ),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.color});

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
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: color.withValues(alpha: 0.2)),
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
