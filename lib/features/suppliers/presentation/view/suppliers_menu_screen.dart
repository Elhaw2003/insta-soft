import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_components_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_durations.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_icon_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/suppliers/presentation/view/helpers/suppliers_menu_items.dart';

class SuppliersMenuScreen extends StatelessWidget {
  const SuppliersMenuScreen({super.key});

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
          AppStrings.suppliersMenuTitle,
          style: AppTextStyles.title.copyWith(
            color: AppColors.primaryDark,
            fontSize: AppFontSize.xl,
          ),
        ),
      ),
      body: suppliersMenuItems.isEmpty
          ? Center(
              child: Text(
                AppStrings.noSupplierReportsYet,
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.secondaryText,
                ),
              ),
            )
          : Padding(
              padding: EdgeInsets.all(AppSpacing.lg),
              child: GridView.builder(
                itemCount: suppliersMenuItems.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: AppSpacing.md,
                  mainAxisSpacing: AppSpacing.md,
                  childAspectRatio: 0.95,
                ),
                itemBuilder: (context, index) {
                  final item = suppliersMenuItems[index];
                  return _SuppliersMenuCard(
                    title: item.title,
                    icon: item.icon,
                    color: item.color,
                    onTap: () => context.push(item.route),
                  );
                },
              ),
            ),
    );
  }
}

class _SuppliersMenuCard extends StatefulWidget {
  const _SuppliersMenuCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  State<_SuppliersMenuCard> createState() => _SuppliersMenuCardState();
}

class _SuppliersMenuCardState extends State<_SuppliersMenuCard> {
  bool _isPressed = false;

  void _setPressed(bool value) {
    if (_isPressed == value) return;
    setState(() => _isPressed = value);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _isPressed ? 0.96 : 1,
      duration: AppDurations.fast,
      child: Material(
        color: AppColors.white,
        elevation: _isPressed ? 1 : 2,
        shadowColor: AppColors.black.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: InkWell(
          onTap: widget.onTap,
          onTapDown: (_) => _setPressed(true),
          onTapUp: (_) => _setPressed(false),
          onTapCancel: () => _setPressed(false),
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: AppComponentSize.homeGroupIconContainer,
                  height: AppComponentSize.homeGroupIconContainer,
                  decoration: BoxDecoration(
                    color: widget.color.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    widget.icon,
                    size: AppIconSize.xl,
                    color: widget.color,
                  ),
                ),
                SizedBox(height: AppSpacing.md),
                Text(
                  widget.title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.primaryText,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
