import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/installments/data/models/active_contract_model.dart';
import 'package:insta_soft_app/features/installments/presentation/view/helpers/installments_formatters.dart';

class ActiveContractCard extends StatelessWidget {
  const ActiveContractCard({super.key, required this.contract});

  final ActiveContractModel contract;

  @override
  Widget build(BuildContext context) {
    final trimmedName = contract.customerName.trim();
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
            Container(width: 5, color: AppColors.primary),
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
                          backgroundColor: AppColors.primaryLight,
                          child: Text(
                            initial,
                            style: AppTextStyles.subtitle.copyWith(
                              color: AppColors.primaryDark,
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
                                contract.customerName,
                                style: AppTextStyles.subtitle.copyWith(
                                  color: AppColors.primaryDark,
                                  fontWeight: FontWeight.w800,
                                  fontSize: AppFontSize.lg,
                                ),
                              ),
                              SizedBox(height: AppSpacing.xs),
                              Text(
                                '${AppStrings.invoiceNumberPrefix}${contract.invoiceNumber}',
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
                    if (contract.notes.isNotEmpty) ...[
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.sm,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.inventory_2_outlined,
                              size: AppFontSize.lg,
                              color: AppColors.primary,
                            ),
                            SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Text(
                                contract.notes,
                                style: AppTextStyles.subtitle.copyWith(
                                  color: AppColors.primaryDark,
                                  fontWeight: FontWeight.w600,
                                  fontSize: AppFontSize.sm,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: AppSpacing.md),
                    ],
                    _InfoRow(
                      label: AppStrings.guarantorName,
                      value: contract.guarantorName,
                    ),
                    SizedBox(height: AppSpacing.md),
                    Divider(
                      height: 1,
                      color: AppColors.greyLight.withValues(alpha: 0.8),
                    ),
                    SizedBox(height: AppSpacing.md),
                    _SectionTitle(title: AppStrings.financialInfo),
                    SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Expanded(
                          child: _MetricTile(
                            label: AppStrings.finalAmount,
                            value: formatInstallmentMoney(contract.finalAmount),
                          ),
                        ),
                        SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: _MetricTile(
                            label: AppStrings.downPayment,
                            value: formatInstallmentMoney(
                              contract.downPayment,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Expanded(
                          child: _MetricTile(
                            label: AppStrings.paidTotal,
                            value: formatInstallmentMoney(contract.paidTotal),
                          ),
                        ),
                        SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: _MetricTile(
                            label: AppStrings.monthlyAmount,
                            value: formatInstallmentMoney(
                              contract.monthlyAmount,
                            ),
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
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              AppStrings.balanceDue,
                              style: AppTextStyles.subtitle.copyWith(
                                color: AppColors.primaryDark,
                                fontWeight: FontWeight.w700,
                                fontSize: AppFontSize.sm,
                              ),
                            ),
                          ),
                          Text(
                            formatInstallmentMoney(contract.balanceDue),
                            style: AppTextStyles.subtitle.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w800,
                              fontSize: AppFontSize.lg,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: AppSpacing.md),
                    _SectionTitle(title: AppStrings.interestInfo),
                    SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        _Chip(
                          label: contract.interestTypeLabel,
                          color: AppColors.primaryDark,
                        ),
                        SizedBox(width: AppSpacing.sm),
                        _Chip(
                          label: _interestValueLabel(contract),
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                    SizedBox(height: AppSpacing.md),
                    _SectionTitle(title: AppStrings.contractDuration),
                    SizedBox(height: AppSpacing.sm),
                    Container(
                      padding: EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        border: Border.all(
                          color: AppColors.greyLight.withValues(alpha: 0.9),
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.calendar_month_outlined,
                                size: AppFontSize.lg,
                                color: AppColors.secondaryText,
                              ),
                              SizedBox(width: AppSpacing.sm),
                              Text(
                                '${contract.months} ${AppStrings.monthsUnit}',
                                style: AppTextStyles.subtitle.copyWith(
                                  color: AppColors.primaryDark,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: AppSpacing.sm),
                          Row(
                            children: [
                              Expanded(
                                child: _DateColumn(
                                  label: AppStrings.startDate,
                                  value: formatInstallmentApiDate(
                                    contract.startDate,
                                  ),
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_rounded,
                                size: AppFontSize.lg,
                                color: AppColors.primary,
                              ),
                              Expanded(
                                child: _DateColumn(
                                  label: AppStrings.endDate,
                                  value: formatInstallmentApiDate(
                                    contract.endDate,
                                  ),
                                  alignEnd: true,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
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

  String _interestValueLabel(ActiveContractModel contract) {
    if (contract.interestType == 0) {
      return '${contract.interestValue}%';
    }
    return formatInstallmentMoney(contract.interestValue);
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: AppTextStyles.subtitle.copyWith(
        color: AppColors.secondaryText,
        fontWeight: FontWeight.w700,
        fontSize: AppFontSize.sm,
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label: ',
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.secondaryText,
            fontSize: AppFontSize.sm,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.primaryDark,
              fontWeight: FontWeight.w700,
              fontSize: AppFontSize.sm,
            ),
          ),
        ),
      ],
    );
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

class _DateColumn extends StatelessWidget {
  const _DateColumn({
    required this.label,
    required this.value,
    this.alignEnd = false,
  });

  final String label;
  final String value;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignEnd
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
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
    );
  }
}
