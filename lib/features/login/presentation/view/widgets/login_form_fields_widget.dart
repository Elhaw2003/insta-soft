import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_text_field_widget.dart';
import 'package:insta_soft_app/core/theme/sizes/app_icon_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';

class LoginFormFieldsWidget extends StatelessWidget {
  const LoginFormFieldsWidget({
    super.key,
    required this.userNameController,
    required this.passwordController,
    required this.userNameFocusNode,
    required this.passwordFocusNode,
    required this.obscurePassword,
    required this.onTogglePasswordVisibility,
  });

  final TextEditingController userNameController;
  final TextEditingController passwordController;
  final FocusNode userNameFocusNode;
  final FocusNode passwordFocusNode;
  final bool obscurePassword;
  final VoidCallback onTogglePasswordVisibility;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextFieldWidget(
          controller: userNameController,
          focusNode: userNameFocusNode,
          hintText: AppStrings.userName,
          prefixIcon: Icons.person_outline_rounded,
          prefixColor: AppColors.primary,
          keyboardType: TextInputType.name,
          textInputAction: TextInputAction.next,
          borderRadius: AppRadius.md,
          fillColor: AppColors.white,
          validator: (v) {
            if (v == null || v.isEmpty) {
              return AppStrings.nameRequired;
            }
            return null;
          },
          onFieldSubmitted: (_) {
            FocusScope.of(context).requestFocus(passwordFocusNode);
          },
        ),
        SizedBox(height: AppSpacing.lg),
        CustomTextFieldWidget(
          controller: passwordController,
          focusNode: passwordFocusNode,
          hintText: AppStrings.password,
          prefixIcon: Icons.lock_outline_rounded,
          prefixColor: AppColors.primary,
          obscureText: obscurePassword,
          textInputAction: TextInputAction.done,
          borderRadius: AppRadius.md,
          fillColor: AppColors.white,
          suffixIcon: obscurePassword
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
          suffixColor: AppColors.secondaryText,
          suffixSize: AppIconSize.lg,
          suffixOnPressed: onTogglePasswordVisibility,
          validator: (v) {
            if (v == null || v.isEmpty) {
              return AppStrings.passwordRequired;
            }
            return null;
          },
          onFieldSubmitted: (_) {
            FocusScope.of(context).unfocus();
          },
        ),
      ],
    );
  }
}
