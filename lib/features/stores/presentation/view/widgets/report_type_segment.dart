import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/stores/presentation/view/helpers/inventory_filter_enums.dart';

class ReportTypeSegment extends StatelessWidget {
  const ReportTypeSegment({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final InventoryReportType value;
  final ValueChanged<InventoryReportType> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          AppStrings.reportTypeLabel,
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w700,
            fontSize: AppFontSize.sm,
          ),
        ),
        SizedBox(height: AppSpacing.xs),
        SegmentedButton<InventoryReportType>(
          segments: [
            ButtonSegment(
              value: InventoryReportType.detailed,
              label: Text(AppStrings.reportTypeDetailed),
              icon: Icon(Icons.view_agenda_outlined),
            ),
            ButtonSegment(
              value: InventoryReportType.summary,
              label: Text(AppStrings.reportTypeSummary),
              icon: Icon(Icons.view_list_outlined),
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
