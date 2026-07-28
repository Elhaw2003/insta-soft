import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/shared_widgets/shimmer_box_widget.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';

class InstallmentStatementsListShimmer extends StatelessWidget {
  const InstallmentStatementsListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(AppSpacing.lg),
      children: [
        Row(
          children: [
            Expanded(
              child: ShimmerBoxWidget(
                width: double.infinity,
                height: AppSpacing.massive * 1.2,
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
            ),
            SizedBox(width: AppSpacing.sm),
            Expanded(
              child: ShimmerBoxWidget(
                width: double.infinity,
                height: AppSpacing.massive * 1.2,
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
            ),
            SizedBox(width: AppSpacing.sm),
            Expanded(
              child: ShimmerBoxWidget(
                width: double.infinity,
                height: AppSpacing.massive * 1.2,
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
            ),
          ],
        ),
        SizedBox(height: AppSpacing.lg),
        for (var i = 0; i < 5; i++) ...[
          ShimmerBoxWidget(
            width: double.infinity,
            height: AppSpacing.massive * 2.8,
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          if (i < 4) SizedBox(height: AppSpacing.md),
        ],
      ],
    );
  }
}
