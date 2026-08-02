import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/stores/presentation/view/helpers/stores_warehouses_menu_items.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/stores_report_menu_tile.dart';

class StoresWarehousesMenuScreen extends StatelessWidget {
  const StoresWarehousesMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.primaryDark,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          AppStrings.storesWarehousesCategoryTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
      ),
      body: ListView.builder(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.xl,
        ),
        itemCount: storesWarehousesMenuSections.length,
        itemBuilder: (context, sectionIndex) {
          final section = storesWarehousesMenuSections[sectionIndex];
          return Padding(
            padding: EdgeInsets.only(
              top: sectionIndex == 0 ? 0 : AppSpacing.lg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  section.header,
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w800,
                    fontSize: AppFontSize.md,
                  ),
                ),
                SizedBox(height: AppSpacing.sm),
                for (var i = 0; i < section.items.length; i++) ...[
                  StoresReportMenuTile(
                    title: section.items[i].title,
                    subtitle: section.items[i].subtitle,
                    icon: section.items[i].icon,
                    onTap: () => context.push(section.items[i].route),
                  ),
                  if (i < section.items.length - 1)
                    SizedBox(height: AppSpacing.sm),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
