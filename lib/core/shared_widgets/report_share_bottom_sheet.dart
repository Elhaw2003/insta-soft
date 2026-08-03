import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_icon_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';

enum ReportShareAction { whatsApp, savePdf }

const Color kWhatsAppGreen = Color(0xFF25D366);
const Color kPdfRed = Color(0xFFD32F2F);

Future<ReportShareAction?> showReportShareBottomSheet(
  BuildContext context, {
  String? whatsAppSubtitle,
  String? pdfSubtitle,
}) {
  return showModalBottomSheet<ReportShareAction>(
    context: context,
    backgroundColor: AppColors.white,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xxl)),
    ),
    builder: (context) => ReportShareBottomSheet(
      whatsAppSubtitle: whatsAppSubtitle,
      pdfSubtitle: pdfSubtitle,
    ),
  );
}

class ReportShareBottomSheet extends StatelessWidget {
  const ReportShareBottomSheet({
    super.key,
    this.whatsAppSubtitle,
    this.pdfSubtitle,
  });

  final String? whatsAppSubtitle;
  final String? pdfSubtitle;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: AppSpacing.xxxl,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.greyLight,
                  borderRadius: BorderRadius.circular(AppRadius.circle),
                ),
              ),
            ),
            SizedBox(height: AppSpacing.lg),
            Text(
              AppStrings.shareReportTitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.title.copyWith(
                color: AppColors.primaryDark,
                fontSize: AppFontSize.xl,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: AppSpacing.lg),
            _ShareOptionTile(
              icon: Icons.chat_rounded,
              title: AppStrings.shareViaWhatsApp,
              subtitle:
                  whatsAppSubtitle ?? AppStrings.shareViaWhatsAppSubtitle,
              accent: kWhatsAppGreen,
              onTap: () =>
                  Navigator.of(context).pop(ReportShareAction.whatsApp),
            ),
            SizedBox(height: AppSpacing.sm),
            _ShareOptionTile(
              icon: Icons.picture_as_pdf_rounded,
              title: AppStrings.saveAsPdf,
              subtitle: pdfSubtitle ?? AppStrings.saveAsPdfSubtitle,
              accent: kPdfRed,
              onTap: () => Navigator.of(context).pop(ReportShareAction.savePdf),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShareOptionTile extends StatelessWidget {
  const _ShareOptionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.accent,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.background,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Row(
            children: [
              Container(
                width: AppSpacing.xxxl + AppSpacing.sm,
                height: AppSpacing.xxxl + AppSpacing.sm,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(icon, color: accent, size: AppIconSize.lg),
              ),
              SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.subtitle.copyWith(
                        color: AppColors.primaryDark,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: AppTextStyles.subtitle.copyWith(
                        color: AppColors.secondaryText,
                        fontSize: AppFontSize.sm,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_back_ios_new_rounded,
                size: AppIconSize.sm,
                color: AppColors.secondaryText,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
