import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_icon_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/accounts/presentation/view/helpers/accounts_menu_items.dart';

class AccountsMenuScreen extends StatelessWidget {
  const AccountsMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.primaryDark,
        elevation: 0,
        centerTitle: true,
        title: Text(
          AppStrings.accountsMenuTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
      ),
      body: accountsMenuItems.isEmpty
          ? Center(
              child: Text(
                AppStrings.noAccountReportsYet,
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.secondaryText,
                ),
              ),
            )
          : ListView.separated(
              padding: EdgeInsets.all(AppSpacing.lg),
              itemCount: accountsMenuItems.length,
              separatorBuilder: (_, _) =>
                  Divider(height: AppSpacing.lg, color: AppColors.greyLight),
              itemBuilder: (context, index) {
                final item = accountsMenuItems[index];
                return _AccountsMenuTile(
                  title: item.title,
                  emoji: item.emoji,
                  enabled: item.route != null,
                  onTap: item.route == null
                      ? null
                      : () => context.push(item.route!),
                );
              },
            ),
    );
  }
}

class _AccountsMenuTile extends StatelessWidget {
  const _AccountsMenuTile({
    required this.title,
    required this.emoji,
    required this.enabled,
    this.onTap,
  });

  final String title;
  final String emoji;
  final bool enabled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      elevation: 1,
      shadowColor: AppColors.black.withValues(alpha: 0.06),
      borderRadius: BorderRadius.circular(AppRadius.lg),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        enabled: enabled,
        leading: Text(emoji, style: TextStyle(fontSize: AppFontSize.xxl)),
        title: Text(
          title,
          style: AppTextStyles.subtitle.copyWith(
            color: enabled ? AppColors.primaryDark : AppColors.secondaryText,
            fontWeight: FontWeight.w700,
          ),
        ),
        trailing: Icon(
          Icons.chevron_right_rounded,
          color: enabled ? AppColors.secondaryText : AppColors.greyLight,
          size: AppIconSize.xl,
        ),
      ),
    );
  }
}
