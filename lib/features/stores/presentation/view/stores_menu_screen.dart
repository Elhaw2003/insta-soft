import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/stores/presentation/view/helpers/stores_category_items.dart';
import 'package:insta_soft_app/features/stores/presentation/view/widgets/stores_category_card.dart';

class StoresMenuScreen extends StatelessWidget {
  const StoresMenuScreen({super.key});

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
          AppStrings.storesMenuTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(AppSpacing.lg),
        itemCount: storesCategoryItems.length,
        separatorBuilder: (_, _) => SizedBox(height: AppSpacing.lg),
        itemBuilder: (context, index) {
          final item = storesCategoryItems[index];
          return StoresCategoryCard(
            title: item.title,
            subtitle: item.subtitle,
            icon: item.icon,
            onTap: () => context.push(item.route),
          );
        },
      ),
    );
  }
}
