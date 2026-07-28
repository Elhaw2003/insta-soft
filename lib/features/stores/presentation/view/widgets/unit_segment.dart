import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/stores/presentation/view/helpers/inventory_filter_enums.dart';

class UnitSegment extends StatelessWidget {
  const UnitSegment({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final InventoryUnit value;
  final ValueChanged<InventoryUnit> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          AppStrings.displayUnitLabel,
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w700,
            fontSize: AppFontSize.sm,
          ),
        ),
        SizedBox(height: AppSpacing.xs),
        SegmentedButton<InventoryUnit>(
          segments: [
            ButtonSegment(
              value: InventoryUnit.large,
              label: Text(AppStrings.unitLarge),
            ),
            ButtonSegment(
              value: InventoryUnit.small,
              label: Text(AppStrings.unitSmall),
            ),
          ],
          selected: {value},
          onSelectionChanged: (selection) {
            if (selection.isEmpty) return;
            onChanged(selection.first);
          },
          style: ButtonStyle(
            foregroundColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return AppColors.white;
              }
              return AppColors.primaryDark;
            }),
            backgroundColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return AppColors.primary;
              }
              return AppColors.white;
            }),
          ),
        ),
      ],
    );
  }
}
