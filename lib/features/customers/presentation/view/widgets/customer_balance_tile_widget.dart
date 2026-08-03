import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_balance_model.dart';

class CustomerBalanceTileWidget extends StatelessWidget {
  const CustomerBalanceTileWidget({
    super.key,
    required this.customer,
    required this.onProfilePressed,
    this.onSharePressed,
  });

  final CustomerBalanceModel customer;
  final VoidCallback onProfilePressed;
  final VoidCallback? onSharePressed;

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
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.xs,
          ),
          childrenPadding: EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          iconColor: AppColors.primary,
          collapsedIconColor: AppColors.secondaryText,
          title: Text(
            "${customer.name} || ${(customer.address).toString()} || ${customer.balance.toStringAsFixed(2)}",
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.primaryDark,
              fontWeight: FontWeight.w700,
            ),
          ),
          subtitle: Padding(
            padding: EdgeInsets.only(top: AppSpacing.xs),
            child: Text(
              '${AppStrings.customerCodeHint}: ${customer.code}',
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.secondaryText,
              ),
            ),
          ),
          children: [
            _InfoRow(
              label: AppStrings.balance,
              value: customer.balance.toStringAsFixed(2),
              valueColor: customer.balance < 0
                  ? AppColors.error
                  : AppColors.success,
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.creditLimit,
              value: customer.creditLimit.toStringAsFixed(2),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(label: AppStrings.phone, value: customer.phone ?? '-'),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(label: AppStrings.address, value: customer.address ?? '-'),
            SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                if (onSharePressed != null) ...[
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: onSharePressed,
                      icon: const Icon(Icons.share_outlined),
                      label: Text(AppStrings.share),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primary,
                        side: BorderSide(color: AppColors.primary),
                        padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: AppSpacing.sm),
                ],
                Expanded(
                  flex: onSharePressed != null ? 1 : 1,
                  child: CustomButtonWidget(
                    title: AppStrings.customerProfile,
                    onPressed: onProfilePressed,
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

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value, this.valueColor});

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.secondaryText,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: AppTextStyles.subtitle.copyWith(
              color: valueColor ?? AppColors.primaryText,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
