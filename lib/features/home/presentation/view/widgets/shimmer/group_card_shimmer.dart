import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/shared_widgets/shimmer_box_widget.dart';
import 'package:insta_soft_app/core/theme/sizes/app_components_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';

class GroupCardShimmer extends StatelessWidget {
  const GroupCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.06),
            blurRadius: AppSpacing.md,
            offset: Offset(0, AppSpacing.xs),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ShimmerBoxWidget(
            width: AppComponentSize.homeGroupIconContainer,
            height: AppComponentSize.homeGroupIconContainer,
            borderRadius: BorderRadius.circular(AppRadius.circle),
          ),
          SizedBox(height: AppSpacing.md),
          ShimmerBoxWidget(
            width: double.infinity,
            height: AppSpacing.lg,
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
        ],
      ),
    );
  }
}
