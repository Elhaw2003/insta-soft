import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_components_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/generated/assets.dart';

class LoginHeaderWidget extends StatelessWidget {
  const LoginHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          Assets.imagesLogo,
          height: AppComponentSize.loginLogo,
          fit: BoxFit.contain,
        ),
        SizedBox(height: AppSpacing.lg),
        Text(
          AppStrings.loginWelcome,
          style: AppTextStyles.title.copyWith(color: AppColors.primaryDark),
        ),
        SizedBox(height: AppSpacing.sm),
        Text(
          AppStrings.loginSubtitle,
          textAlign: TextAlign.center,
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.secondaryText,
          ),
        ),
      ],
    );
  }
}
