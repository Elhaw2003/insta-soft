import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/shared_widgets/shimmer_box_widget.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';

class InventorySkeleton extends StatelessWidget {
  const InventorySkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      children: [
        for (var i = 0; i < 6; i++) ...[
          ShimmerBoxWidget(
            width: double.infinity,
            height: AppSpacing.massive * 1.5,
            borderRadius: BorderRadius.circular(AppRadius.xl),
          ),
          if (i < 5) SizedBox(height: AppSpacing.md),
        ],
      ],
    );
  }
}
