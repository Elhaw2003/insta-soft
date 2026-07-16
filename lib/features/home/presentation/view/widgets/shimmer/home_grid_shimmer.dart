import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/features/home/presentation/view/widgets/shimmer/group_card_shimmer.dart';

class HomeGridShimmer extends StatelessWidget {
  const HomeGridShimmer({super.key});

  static const int _itemCount = 8;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _itemCount,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppSpacing.md,
        mainAxisSpacing: AppSpacing.md,
        childAspectRatio: 0.95,
      ),
      itemBuilder: (context, index) => const GroupCardShimmer(),
    );
  }
}
