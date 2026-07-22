import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/shared_widgets/shimmer_box_widget.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';

class SupplierBalancesListShimmer extends StatelessWidget {
  const SupplierBalancesListShimmer({super.key, this.height});

  final double? height;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.all(AppSpacing.lg),
      itemCount: 6,
      separatorBuilder: (_, _) => SizedBox(height: AppSpacing.md),
      itemBuilder: (_, _) => ShimmerBoxWidget(
        width: double.infinity,
        height: AppSpacing.massive * (height ?? 1.3),
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
    );
  }
}
