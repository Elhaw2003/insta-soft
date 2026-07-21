import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_icon_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_period_helper.dart';

class CustomerPeriodSelectorWidget extends StatelessWidget {
  const CustomerPeriodSelectorWidget({
    super.key,
    required this.period,
    required this.dateFrom,
    required this.dateTo,
    required this.onPeriodSelected,
    required this.onCustomRangeSelected,
  });

  final int? period;
  final String? dateFrom;
  final String? dateTo;
  final ValueChanged<int> onPeriodSelected;
  final void Function(String dateFrom, String dateTo) onCustomRangeSelected;

  String get _label {
    if (dateFrom != null && dateTo != null) {
      return '$dateFrom  →  $dateTo';
    }
    return CustomerPeriodHelper.labelFor(
      period ?? CustomerPeriodHelper.defaultPeriod,
    );
  }

  Future<void> _openSheet(BuildContext context) async {
    final selected = await showModalBottomSheet<Object>(
      context: context,
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.lg,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: AppSpacing.huge,
                    height: AppSpacing.xs,
                    decoration: BoxDecoration(
                      color: AppColors.greyLight,
                      borderRadius: BorderRadius.circular(AppRadius.circle),
                    ),
                  ),
                ),
                SizedBox(height: AppSpacing.lg),
                Text(
                  AppStrings.selectPeriod,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.primaryDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: AppSpacing.md),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      ...CustomerPeriodHelper.periods.map((value) {
                        final isSelected =
                            dateFrom == null && period == value;
                        return ListTile(
                          title: Text(
                            CustomerPeriodHelper.labelFor(value),
                            style: AppTextStyles.subtitle.copyWith(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.primaryText,
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                          ),
                          trailing: isSelected
                              ? Icon(
                                  Icons.check_rounded,
                                  color: AppColors.primary,
                                  size: AppIconSize.lg,
                                )
                              : null,
                          onTap: () => Navigator.pop(context, value),
                        );
                      }),
                      const Divider(),
                      ListTile(
                        leading: Icon(
                          Icons.date_range_rounded,
                          color: AppColors.primary,
                        ),
                        title: Text(
                          AppStrings.customDateRange,
                          style: AppTextStyles.subtitle.copyWith(
                            color: AppColors.primaryText,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        onTap: () => Navigator.pop(context, 'custom'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (!context.mounted || selected == null) return;

    if (selected is int) {
      onPeriodSelected(selected);
      return;
    }

    if (selected == 'custom') {
      final range = await showDateRangePicker(
        context: context,
        firstDate: DateTime(2020),
        lastDate: DateTime.now(),
        initialDateRange: dateFrom != null && dateTo != null
            ? DateTimeRange(
                start: DateTime.tryParse(dateFrom!) ?? DateTime.now(),
                end: DateTime.tryParse(dateTo!) ?? DateTime.now(),
              )
            : null,
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: AppColors.primary,
                onPrimary: AppColors.white,
                surface: AppColors.white,
                onSurface: AppColors.primaryText,
              ),
            ),
            child: child!,
          );
        },
      );

      if (range == null) return;
      final from =
          '${range.start.year.toString().padLeft(4, '0')}-${range.start.month.toString().padLeft(2, '0')}-${range.start.day.toString().padLeft(2, '0')}';
      final to =
          '${range.end.year.toString().padLeft(4, '0')}-${range.end.month.toString().padLeft(2, '0')}-${range.end.day.toString().padLeft(2, '0')}';
      onCustomRangeSelected(from, to);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        side: BorderSide(color: AppColors.greyLight),
      ),
      child: InkWell(
        onTap: () => _openSheet(context),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Row(
            children: [
              Icon(
                Icons.calendar_month_rounded,
                color: AppColors.primary,
                size: AppIconSize.lg,
              ),
              SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  _label,
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.primaryText,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Icon(
                Icons.keyboard_arrow_down_rounded,
                color: AppColors.secondaryText,
                size: AppIconSize.xl,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
