import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_durations.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_statistics_model.dart';

class CustomerSummaryCardWidget extends StatelessWidget {
  const CustomerSummaryCardWidget({super.key, required this.customer});

  final CustomerStatisticsCustomerModel customer;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: AppDurations.slow,
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, (1 - value) * AppSpacing.md),
            child: child,
          ),
        );
      },
      child: Material(
        color: AppColors.primaryDark,
        elevation: 2,
        shadowColor: AppColors.primaryDark.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                customer.name,
                style: AppTextStyles.title.copyWith(
                  color: AppColors.white,
                  fontSize: AppFontSize.xl,
                ),
              ),
              SizedBox(height: AppSpacing.xs),
              Text(
                '${AppStrings.customerCodeHint}: ${customer.code}',
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.white.withValues(alpha: 0.85),
                ),
              ),
              SizedBox(height: AppSpacing.lg),
              Text(
                AppStrings.balance,
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.white.withValues(alpha: 0.75),
                ),
              ),
              SizedBox(height: AppSpacing.xs),
              Text(
                customer.balance.toStringAsFixed(2),
                style: AppTextStyles.title.copyWith(
                  color: AppColors.white,
                  fontSize: AppFontSize.display,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
