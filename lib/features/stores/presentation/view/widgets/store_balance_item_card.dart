import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/stores/data/models/store_balance_item_model.dart';

class StoreBalanceItemCard extends StatelessWidget {
  const StoreBalanceItemCard({super.key, required this.item});

  final StoreBalanceItemModel item;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      elevation: 1.5,
      shadowColor: AppColors.black.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        style: AppTextStyles.subtitle.copyWith(
                          color: AppColors.primaryDark,
                          fontWeight: FontWeight.w800,
                          fontSize: AppFontSize.md,
                        ),
                      ),
                      SizedBox(height: AppSpacing.xs),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: [
                          _Badge(
                            label: item.itemCode,
                            background: AppColors.primaryLight,
                            foreground: AppColors.primary,
                          ),
                          _Badge(
                            label: item.unit,
                            background: AppColors.background,
                            foreground: AppColors.primaryDark,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.md),
            _InfoRow(
              label: AppStrings.buyPriceLabel,
              value: _formatNum(item.buyPrice),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.balanceLabel,
              value: _formatNum(item.balance),
            ),
            SizedBox(height: AppSpacing.md),
            Divider(
              color: AppColors.greyLight.withValues(alpha: 0.6),
              height: 1,
            ),
            SizedBox(height: AppSpacing.md),
            _InfoRow(
              label: AppStrings.balanceCostLabel,
              value: _formatNum(item.cost),
              emphasize: true,
            ),
          ],
        ),
      ),
    );
  }

  String _formatNum(num value) {
    if (value % 1 == 0) return value.toInt().toString();
    return value.toStringAsFixed(2);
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
              color: emphasize
                  ? AppColors.primaryDark
                  : AppColors.secondaryText,
              fontSize: AppFontSize.sm,
              fontWeight: emphasize ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: emphasize ? AppColors.success : AppColors.background,
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Text(
            value,
            style: AppTextStyles.subtitle.copyWith(
              color: emphasize ? AppColors.white : AppColors.primaryDark,
              fontWeight: FontWeight.w800,
              fontSize: emphasize ? AppFontSize.md : AppFontSize.sm,
            ),
          ),
        ),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Text(
        label,
        style: AppTextStyles.subtitle.copyWith(
          color: foreground,
          fontSize: AppFontSize.xs,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
