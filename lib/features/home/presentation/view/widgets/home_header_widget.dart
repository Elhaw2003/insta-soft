import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_icon_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';

class HomeHeaderWidget extends StatelessWidget {
  const HomeHeaderWidget({
    super.key,
    required this.onLogoutPressed,
  });

  final VoidCallback onLogoutPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                AppStrings.reportsTitle,
                style: AppTextStyles.title.copyWith(
                  color: AppColors.primaryDark,
                ),
              ),
            ),
            _LogoutButton(onPressed: onLogoutPressed),
          ],
        ),
        SizedBox(height: AppSpacing.xs),
        Text(
          AppStrings.reportsSubtitle,
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.secondaryText,
          ),
        ),
      ],
    );
  }
}

class _LogoutButton extends StatefulWidget {
  const _LogoutButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  State<_LogoutButton> createState() => _LogoutButtonState();
}

class _LogoutButtonState extends State<_LogoutButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _pressed ? 0.94 : 1,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onPressed,
          onHighlightChanged: (value) {
            setState(() => _pressed = value);
          },
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.error.withValues(alpha: 0.12),
                  AppColors.primary.withValues(alpha: 0.10),
                ],
              ),
              border: Border.all(
                color: AppColors.error.withValues(alpha: 0.25),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.sm),
              child: Icon(
                Icons.logout_rounded,
                size: AppIconSize.lg,
                color: AppColors.error,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
