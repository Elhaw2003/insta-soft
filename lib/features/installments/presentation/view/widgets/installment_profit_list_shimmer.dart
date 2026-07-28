import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/shared_widgets/shimmer_box_widget.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';

class InstallmentProfitListShimmer extends StatelessWidget {
  const InstallmentProfitListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(AppSpacing.lg),
      children: [
        ShimmerBoxWidget(
          width: double.infinity,
          height: AppSpacing.massive * 1.5,
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        SizedBox(height: AppSpacing.lg),
        for (var i = 0; i < 4; i++) ...[
          ShimmerBoxWidget(
            width: double.infinity,
            height: AppSpacing.massive * 3.2,
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          if (i < 3) SizedBox(height: AppSpacing.md),
        ],
      ],
    );
  }
}
