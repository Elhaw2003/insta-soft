import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_components_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_durations.dart';
import 'package:insta_soft_app/core/theme/sizes/app_icon_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/features/home/data/models/reports_catalog_model.dart';
import 'package:insta_soft_app/features/home/presentation/view/widgets/report_group_icon_helper.dart';

class HomeGroupCardWidget extends StatefulWidget {
  const HomeGroupCardWidget({
    super.key,
    required this.group,
    required this.onTap,
  });

  final ReportGroupModel group;
  final VoidCallback onTap;

  @override
  State<HomeGroupCardWidget> createState() => _HomeGroupCardWidgetState();
}

class _HomeGroupCardWidgetState extends State<HomeGroupCardWidget> {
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
      curve: Curves.easeOut,
      child: AnimatedContainer(
        duration: AppDurations.normal,
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(
                alpha: _isPressed ? 0.04 : 0.08,
              ),
              blurRadius: _isPressed ? AppSpacing.sm : AppSpacing.lg,
              offset: Offset(0, _isPressed ? AppSpacing.xs : AppSpacing.sm),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            splashColor: AppColors.primary.withValues(alpha: 0.08),
            highlightColor: AppColors.primary.withValues(alpha: 0.04),
            onTap: widget.onTap,
            onTapDown: (_) => _setPressed(true),
            onTapUp: (_) => _setPressed(false),
            onTapCancel: () => _setPressed(false),
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.lg),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: AppComponentSize.homeGroupIconContainer,
                    height: AppComponentSize.homeGroupIconContainer,
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      ReportGroupIconHelper.iconForGroupModel(widget.group),
                      size: AppIconSize.xl,
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(height: AppSpacing.md),
                  Text(
                    widget.group.nameAr,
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
      ),
    );
  }
}
