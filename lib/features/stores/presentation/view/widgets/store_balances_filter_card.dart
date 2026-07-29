import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/stores/data/models/stock_store_model.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/store_dropdown_field.dart';

class StoreBalancesFilterCard extends StatelessWidget {
  const StoreBalancesFilterCard({
    super.key,
    required this.stores,
    required this.selectedStoreCode,
    required this.isLoadingStores,
    required this.storesError,
    required this.isSubmitting,
    required this.onStoreChanged,
    required this.onSubmit,
  });

  final List<StockStoreModel> stores;
  final String? selectedStoreCode;
  final bool isLoadingStores;
  final String? storesError;
  final bool isSubmitting;
  final ValueChanged<String?> onStoreChanged;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      elevation: 2,
      shadowColor: AppColors.black.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: Icon(Icons.tune_rounded, color: AppColors.primary),
                ),
                SizedBox(width: AppSpacing.md),
                Text(
                  AppStrings.reportFilters,
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.primaryDark,
                    fontWeight: FontWeight.w800,
                    fontSize: AppFontSize.lg,
                  ),
                ),
              ],
            ),
            if (storesError != null) ...[
              SizedBox(height: AppSpacing.md),
              Text(
                storesError!,
                style: AppTextStyles.subtitle.copyWith(color: AppColors.error),
              ),
            ],
            SizedBox(height: AppSpacing.lg),
            StoreDropdownField(
              stores: stores,
              selectedStoreCode: selectedStoreCode,
              isLoading: isLoadingStores,
              onChanged: onStoreChanged,
            ),
            SizedBox(height: AppSpacing.lg),
            CustomButtonWidget(
              title: AppStrings.showReport,
              isLoading: isSubmitting,
              onPressed: isLoadingStores ? null : onSubmit,
            ),
          ],
        ),
      ),
    );
  }
}
