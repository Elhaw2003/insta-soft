import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_button_widget.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';

class LoginActionsWidget extends StatelessWidget {
  const LoginActionsWidget({
    super.key,
    required this.onLoginPressed,
    required this.onForgotPasswordPressed,
    this.isLoading = false,
  });

  final VoidCallback onLoginPressed;
  final VoidCallback onForgotPasswordPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: TextButton(
            onPressed: onForgotPasswordPressed,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              AppStrings.forgotPassword,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        SizedBox(height: AppSpacing.xxl),
        CustomButtonWidget(
          title: AppStrings.login,
          onPressed: onLoginPressed,
          isLoading: isLoading,
        ),
      ],
    );
  }
}
