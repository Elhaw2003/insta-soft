import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/features/home/data/models/reports_catalog_model.dart';
import 'package:insta_soft_app/features/home/presentation/view/widgets/home_group_card_widget.dart';

class HomeGroupsGridWidget extends StatelessWidget {
  const HomeGroupsGridWidget({
    super.key,
    required this.groups,
    required this.onGroupTap,
  });

  final List<ReportGroupModel> groups;
  final ValueChanged<ReportGroupModel> onGroupTap;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: groups.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppSpacing.md,
        mainAxisSpacing: AppSpacing.md,
        childAspectRatio: 0.95,
      ),
      itemBuilder: (context, index) {
        final group = groups[index];
        return HomeGroupCardWidget(
          group: group,
          onTap: () => onGroupTap(group),
        );
      },
    );
  }
}
