import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/theme/sizes/app_icon_size.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';

class ErrorRouteScreen extends StatelessWidget {
  const ErrorRouteScreen({super.key, required this.error});
  final String? error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                color: AppColors.error,
                size: AppIconSize.xxl,
              ),
              SizedBox(height: AppSpacing.lg),
              Text('Page not found', style: AppTextStyles.title),
              SizedBox(height: AppSpacing.sm),
              Text(
                error ?? 'The page you are looking for does not exist.',
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.secondaryText,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
