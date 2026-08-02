import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/stores/data/models/store_movement_cost_item_model.dart';

class StoreMovementCostItemCard extends StatelessWidget {
  const StoreMovementCostItemCard({super.key, required this.item});

  final StoreMovementCostItemModel item;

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
            _SectionTitle(label: AppStrings.quantityLabel),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.openingBalanceLabel,
              value: _formatNum(item.openingQty),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.incomingQuantityLabel,
              value: _formatNum(item.inQty),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.outgoingQuantityLabel,
              value: _formatNum(item.outQty),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.currentBalanceLabel,
              value: _formatNum(item.currentQty),
              emphasize: true,
            ),
            SizedBox(height: AppSpacing.md),
            Divider(
              color: AppColors.greyLight.withValues(alpha: 0.6),
              height: 1,
            ),
            SizedBox(height: AppSpacing.md),
            _SectionTitle(label: AppStrings.totalCostLabel),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.openingCostLabel,
              value: _formatNum(item.openingCost),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.incomingCostLabel,
              value: _formatNum(item.inCost),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.outgoingCostLabel,
              value: _formatNum(item.outCost),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: AppStrings.currentCostLabel,
              value: _formatNum(item.currentCost),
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

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: AppTextStyles.subtitle.copyWith(
        color: AppColors.primary,
        fontWeight: FontWeight.w800,
        fontSize: AppFontSize.sm,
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
