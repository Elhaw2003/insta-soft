import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/stores/data/models/item_purchase_total_model.dart';
import 'package:insta_soft_app/features/stores/data/models/item_sales_total_model.dart';

class ItemTotalsCard extends StatelessWidget {
  const ItemTotalsCard({
    super.key,
    required this.itemCode,
    required this.name,
    this.unit,
    required this.qty,
    required this.returnQty,
    required this.netQty,
    required this.total,
    required this.returnTotal,
    required this.netTotal,
    this.quantitiesSectionTitle = AppStrings.quantitiesSectionTitle,
    this.amountsSectionTitle = AppStrings.salesAmountsSectionTitle,
    this.soldQtyLabel = AppStrings.soldQuantityLabel,
    this.returnedQtyLabel = AppStrings.returnedQuantityLabel,
    this.netQtyLabel = AppStrings.netQuantityLabel,
    this.totalAmountLabel = AppStrings.totalSalesLabel,
    this.returnedAmountLabel = AppStrings.returnedSalesLabel,
    this.netAmountLabel = AppStrings.netSalesLabel,
  });

  factory ItemTotalsCard.fromSalesTotal(ItemSalesTotalModel item) {
    return ItemTotalsCard(
      itemCode: item.itemCode,
      name: item.name,
      unit: item.unit,
      qty: item.qty,
      returnQty: item.returnQty,
      netQty: item.netQty,
      total: item.total,
      returnTotal: item.returnTotal,
      netTotal: item.netTotal,
    );
  }

  factory ItemTotalsCard.fromPurchaseTotal(ItemPurchaseTotalModel item) {
    return ItemTotalsCard(
      itemCode: item.itemCode,
      name: item.name,
      unit: item.unit,
      qty: item.qty,
      returnQty: item.returnQty,
      netQty: item.netQty,
      total: item.total,
      returnTotal: item.returnTotal,
      netTotal: item.netTotal,
      amountsSectionTitle: AppStrings.purchaseAmountsSectionTitle,
      soldQtyLabel: AppStrings.purchasedQuantityLabel,
      totalAmountLabel: AppStrings.totalPurchasesLabel,
      returnedAmountLabel: AppStrings.returnedPurchasesLabel,
      netAmountLabel: AppStrings.netPurchasesLabel,
    );
  }

  final String itemCode;
  final String name;
  final String? unit;
  final num qty;
  final num returnQty;
  final num netQty;
  final num total;
  final num returnTotal;
  final num netTotal;
  final String quantitiesSectionTitle;
  final String amountsSectionTitle;
  final String soldQtyLabel;
  final String returnedQtyLabel;
  final String netQtyLabel;
  final String totalAmountLabel;
  final String returnedAmountLabel;
  final String netAmountLabel;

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
                Container(
                  width: AppSpacing.xxxl + AppSpacing.sm,
                  height: AppSpacing.xxxl + AppSpacing.sm,
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  child: Icon(
                    Icons.inventory_2_outlined,
                    color: AppColors.primary,
                    size: 22,
                  ),
                ),
                SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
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
                            label: itemCode,
                            background: AppColors.primaryLight,
                            foreground: AppColors.primary,
                          ),
                          if (unit != null && unit!.isNotEmpty)
                            _Badge(
                              label: unit!,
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
            _SectionTitle(label: quantitiesSectionTitle),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(label: soldQtyLabel, value: _formatNum(qty)),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(label: returnedQtyLabel, value: _formatNum(returnQty)),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: netQtyLabel,
              value: _formatNum(netQty),
              emphasize: true,
            ),
            SizedBox(height: AppSpacing.md),
            Divider(
              color: AppColors.greyLight.withValues(alpha: 0.6),
              height: 1,
            ),
            SizedBox(height: AppSpacing.md),
            _SectionTitle(label: amountsSectionTitle),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(label: totalAmountLabel, value: _formatNum(total)),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: returnedAmountLabel,
              value: _formatNum(returnTotal),
            ),
            SizedBox(height: AppSpacing.sm),
            _InfoRow(
              label: netAmountLabel,
              value: _formatNum(netTotal),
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
              color: emphasize ? AppColors.primaryDark : AppColors.secondaryText,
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
            color: emphasize ? AppColors.primary : AppColors.background,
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
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 2,
      ),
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
