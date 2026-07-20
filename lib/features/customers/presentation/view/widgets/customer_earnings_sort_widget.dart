import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_icon_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';

class CustomerEarningsSortWidget extends StatelessWidget {
  const CustomerEarningsSortWidget({
    super.key,
    required this.sort,
    required this.onSortChanged,
  });

  final String sort;
  final ValueChanged<String> onSortChanged;

  @override
  Widget build(BuildContext context) {
    final isDesc = sort == 'desc';

    return Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        side: BorderSide(color: AppColors.greyLight),
      ),
      child: InkWell(
        onTap: () => onSortChanged(isDesc ? 'asc' : 'desc'),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Row(
            children: [
              Icon(
                isDesc
                    ? Icons.arrow_downward_rounded
                    : Icons.arrow_upward_rounded,
                color: AppColors.primary,
                size: AppIconSize.lg,
              ),
              SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  isDesc
                      ? AppStrings.sortProfitDesc
                      : AppStrings.sortProfitAsc,
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.primaryText,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Icon(
                Icons.swap_vert_rounded,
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
