import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:insta_soft_app/core/routing/app_routes.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_trial_balance_model.dart';
import 'package:insta_soft_app/features/suppliers/presentation/view/helpers/supplier_item_movement_args.dart';

class SupplierTrialBalanceTileWidget extends StatelessWidget {
  const SupplierTrialBalanceTileWidget({super.key, required this.item});

  final SupplierTrialBalanceModel item;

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
              item.name,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: AppSpacing.xs),
            Text(
              '${AppStrings.supplierCodeHint}: ${item.code}',
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.secondaryText,
              ),
            ),
            SizedBox(height: AppSpacing.md),
            Container(
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(color: AppColors.greyLight),
              ),
              child: Column(
                children: [
                  _TableHeader(),
                  _AmountRow(
                    label: AppStrings.openingBalance,
                    amounts: item.opening,
                  ),
                  _AmountRow(
                    label: AppStrings.periodMovement,
                    amounts: item.period,
                  ),
                  _AmountRow(
                    label: AppStrings.closingTotal,
                    amounts: item.total,
                    isEmphasized: true,
                  ),
                ],
              ),
            ),
            SizedBox(height: AppSpacing.lg),
            CustomButtonWidget(
              title: AppStrings.supplierAccountMovementTitle,
              onPressed: () {
                context.push(
                  AppRoutes.supplierAccountMovement,
                  extra: item.code,
                );
              },
            ),
            SizedBox(height: AppSpacing.sm),
            CustomButtonWidget(
              title: AppStrings.supplierItemMovementTitle,
              onPressed: () {
                context.push(
                  AppRoutes.supplierItemMovement,
                  extra: SupplierItemMovementArgs(
                    supplierCode: item.code,
                    supplierName: item.name,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _TableHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.md)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              AppStrings.statement,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Expanded(
            child: Text(
              AppStrings.debit,
              textAlign: TextAlign.end,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.error,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Expanded(
            child: Text(
              AppStrings.credit,
              textAlign: TextAlign.end,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.success,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AmountRow extends StatelessWidget {
  const _AmountRow({
    required this.label,
    required this.amounts,
    this.isEmphasized = false,
  });

  final String label;
  final SupplierDebitCreditAmounts amounts;
  final bool isEmphasized;

  @override
  Widget build(BuildContext context) {
    final textStyle = AppTextStyles.subtitle.copyWith(
      color: isEmphasized ? AppColors.primaryDark : AppColors.primaryText,
      fontWeight: isEmphasized ? FontWeight.w700 : FontWeight.w500,
    );

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        border: isEmphasized
            ? Border(top: BorderSide(color: AppColors.greyLight))
            : null,
        color: isEmphasized
            ? AppColors.primary.withValues(alpha: 0.04)
            : null,
      ),
      child: Row(
        children: [
          Expanded(flex: 2, child: Text(label, style: textStyle)),
          Expanded(
            child: Text(
              amounts.debit.toStringAsFixed(2),
              textAlign: TextAlign.end,
              style: textStyle.copyWith(
                color: amounts.debit > 0
                    ? AppColors.error
                    : AppColors.secondaryText,
              ),
            ),
          ),
          Expanded(
            child: Text(
              amounts.credit.toStringAsFixed(2),
              textAlign: TextAlign.end,
              style: textStyle.copyWith(
                color: amounts.credit > 0
                    ? AppColors.success
                    : AppColors.secondaryText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
