import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_components_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_icon_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';

class CustomTextFieldWidget extends StatelessWidget {
  const CustomTextFieldWidget({
    super.key,
    this.controller,
    this.minLines = 1,
    this.maxLines,
    this.helperMaxLines = 1,
    this.keyboardType,
    this.obscureText = false,
    this.validator,
    this.keyboardAppearance = Brightness.light,
    this.cursorColor,
    this.obscuringCharacter = '•',
    this.selectionColor,
    this.selectionHandleColor,
    this.borderRadius,
    this.borderWidth,
    this.fillColor,
    this.enableBorderColor,
    this.errorBorderColor,
    this.focusBorderColor,
    this.hintText,
    this.hintTextStyle,
    this.helperText,
    this.helperTextStyle,
    this.prefixIcon,
    this.suffixIcon,
    this.suffixColor,
    this.prefixColor,
    this.suffixSize,
    this.prefixSize,
    this.suffixOnPressed,
    this.prefixOnPressed,
    this.textDirection,
    this.hintTextDirection,
    this.width,
    this.fieldEnabled = true,
    this.inputFormatters,
    this.onChanged,
    this.focusNode,
    this.autoFocus = false,
    this.textInputAction,
    this.onFieldSubmitted,
  });

  final TextEditingController? controller;
  final int minLines;
  final int? maxLines;
  final int helperMaxLines;
  final TextInputType? keyboardType;
  final bool obscureText;
  final String? Function(String?)? validator;
  final Brightness keyboardAppearance;
  final Color? fillColor;
  final Color? cursorColor;
  final Color? selectionColor;
  final Color? selectionHandleColor;
  final Color? enableBorderColor;
  final Color? errorBorderColor;
  final Color? focusBorderColor;
  final String obscuringCharacter;
  final double? borderRadius;
  final double? borderWidth;
  final String? hintText;
  final String? helperText;
  final TextStyle? hintTextStyle;
  final TextStyle? helperTextStyle;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final Color? suffixColor;
  final Color? prefixColor;
  final double? suffixSize;
  final double? prefixSize;
  final VoidCallback? suffixOnPressed;
  final VoidCallback? prefixOnPressed;
  final TextDirection? textDirection;
  final TextDirection? hintTextDirection;
  final double? width;
  final bool fieldEnabled;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final FocusNode? focusNode;
  final bool autoFocus;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    final isRTL = Directionality.of(context) == TextDirection.rtl;
    final radius = borderRadius ?? AppRadius.sm;
    final strokeWidth = borderWidth ?? AppComponentSize.borderWidth;
    final hintStyle =
        hintTextStyle ??
        AppTextStyles.subtitle.copyWith(color: AppColors.secondaryText);
    final helperStyle =
        helperTextStyle ??
        AppTextStyles.subtitle.copyWith(color: AppColors.secondaryText);

    return SizedBox(
      width: width ?? double.infinity,
      child: Theme(
        data: Theme.of(context).copyWith(
          textSelectionTheme: TextSelectionThemeData(
            selectionColor:
                selectionColor ?? AppColors.primary.withValues(alpha: 0.5),
            selectionHandleColor: selectionHandleColor ?? AppColors.primary,
          ),
        ),
        child: TextFormField(
          autofocus: autoFocus,
          focusNode: focusNode,
          enabled: fieldEnabled,
          scrollPadding: EdgeInsets.only(
            bottom: AppComponentSize.inputScrollPadding,
          ),
          controller: controller,
          onChanged: onChanged,
          minLines: minLines,
          maxLines: obscureText ? 1 : (maxLines ?? minLines),
          keyboardType: keyboardType ?? TextInputType.text,
          obscureText: obscureText,
          validator: validator,
          keyboardAppearance: keyboardAppearance,
          cursorColor: cursorColor ?? AppColors.primary,
          obscuringCharacter: obscuringCharacter,
          textDirection: textDirection,
          inputFormatters: inputFormatters,
          textInputAction: textInputAction,
          onFieldSubmitted: onFieldSubmitted,
          style: AppTextStyles.subtitle.copyWith(color: AppColors.primaryText),
          textAlign: isRTL ? TextAlign.right : TextAlign.left,
          decoration: InputDecoration(
            hintTextDirection:
                hintTextDirection ??
                (isRTL ? TextDirection.rtl : TextDirection.ltr),
            helperText: helperText,
            helperStyle: helperStyle,
            helperMaxLines: helperMaxLines,
            hintText: hintText,
            hintStyle: hintStyle,
            fillColor: fillColor ?? AppColors.white,
            filled: true,
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            prefixIcon: _buildIcon(
              icon: prefixIcon,
              color: prefixColor ?? AppColors.primaryText,
              size: prefixSize ?? AppIconSize.lg,
              onPressed: prefixOnPressed,
            ),
            suffixIcon: _buildIcon(
              icon: suffixIcon,
              color: suffixColor ?? AppColors.secondaryText,
              size: suffixSize ?? AppIconSize.lg,
              onPressed: suffixOnPressed,
              highlightColor: AppColors.primary.withValues(alpha: 0.3),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius),
              borderSide: BorderSide(
                color: enableBorderColor ?? AppColors.greyLight,
                width: strokeWidth,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius),
              borderSide: BorderSide(
                color: focusBorderColor ?? AppColors.primary,
                width: strokeWidth,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius),
              borderSide: BorderSide(
                color: errorBorderColor ?? AppColors.error,
                width: strokeWidth,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius),
              borderSide: BorderSide(
                color: errorBorderColor ?? AppColors.error,
                width: strokeWidth,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget? _buildIcon({
    required IconData? icon,
    required Color color,
    required double size,
    VoidCallback? onPressed,
    Color? highlightColor,
  }) {
    if (icon == null) return null;

    final iconWidget = Icon(icon, color: color, size: size);

    if (onPressed == null) {
      return Padding(padding: EdgeInsets.all(AppSpacing.sm), child: iconWidget);
    }

    return IconButton(
      onPressed: onPressed,
      highlightColor: highlightColor,
      icon: iconWidget,
    );
  }
}
