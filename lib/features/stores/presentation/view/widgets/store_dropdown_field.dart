import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/stores/data/models/stock_store_model.dart';

class StoreDropdownField extends StatelessWidget {
  const StoreDropdownField({
    super.key,
    required this.stores,
    required this.selectedStoreCode,
    required this.isLoading,
    required this.onChanged,
    this.errorText,
  });

  final List<StockStoreModel> stores;
  final String? selectedStoreCode;
  final bool isLoading;
  final ValueChanged<String?> onChanged;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          AppStrings.storeLabel,
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w700,
            fontSize: AppFontSize.sm,
          ),
        ),
        SizedBox(height: AppSpacing.xs),
        if (isLoading)
          Container(
            height: AppSpacing.massive * 0.75,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: AppColors.greyLight),
            ),
            child: SizedBox(
              width: AppSpacing.xl,
              height: AppSpacing.xl,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.primary,
              ),
            ),
          )
        else
          InputDecorator(
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.background,
              contentPadding: EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.lg),
                borderSide: BorderSide(color: AppColors.greyLight),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.lg),
                borderSide: BorderSide(color: AppColors.greyLight),
              ),
              errorText: errorText,
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: selectedStoreCode,
                hint: Text(
                  AppStrings.selectStoreHint,
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.secondaryText,
                  ),
                ),
                borderRadius: BorderRadius.circular(AppRadius.lg),
                icon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: AppColors.primary,
                ),
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.primaryDark,
                  fontWeight: FontWeight.w600,
                ),
                items: stores
                    .map(
                      (store) => DropdownMenuItem<String>(
                        value: store.code,
                        child: Text(store.name),
                      ),
                    )
                    .toList(),
                onChanged: onChanged,
              ),
            ),
          ),
      ],
    );
  }
}
