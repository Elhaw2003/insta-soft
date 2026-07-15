import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';

/// =======================================================
/// AppTextStyles
/// -------------------------------------------------------
/// ستايلات النصوص المستخدمة داخل التطبيق.
///
/// - العنوان: [title]
/// - العنوان الفرعي: [subtitle]
///
/// الخط: Cairo (google_fonts)
/// الأحجام: عبر [AppFontSize] (flutter_screenutil)
/// =======================================================
class AppTextStyles {
  AppTextStyles._();

  /// عنوان رئيسي
  static TextStyle get title => GoogleFonts.cairo(
    fontSize: AppFontSize.heading,
    fontWeight: FontWeight.w700,
  );

  /// عنوان فرعي / نص مساعد
  static TextStyle get subtitle =>
      GoogleFonts.cairo(fontSize: AppFontSize.lg, fontWeight: FontWeight.w400);
}
