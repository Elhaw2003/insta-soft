import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_components_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_icon_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/generated/assets.dart';

class PublicServicesScreen extends StatelessWidget {
  const PublicServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.white,
            foregroundColor: AppColors.primaryDark,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            title: Text(
              AppStrings.publicServicesTitle,
              style: AppTextStyles.title.copyWith(
                color: AppColors.primaryDark,
                fontSize: AppFontSize.xl,
              ),
            ),
          ),
          // Soft brand atmosphere behind the hero
          SliverToBoxAdapter(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.primaryLight,
                    AppColors.background,
                  ],
                ),
              ),
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.md,
                  AppSpacing.lg,
                  AppSpacing.sm,
                ),
                child: const _ServicesHero(),
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.xxxl,
            ),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _ServicesCategoryCard(
                  icon: Icons.laptop_mac_rounded,
                  title: AppStrings.publicServicesSoftwareTitle,
                  items: AppStrings.publicServicesSoftwareItems,
                  accent: AppColors.primary,
                ),
                SizedBox(height: AppSpacing.lg),
                _ServicesCategoryCard(
                  icon: Icons.devices_other_rounded,
                  title: AppStrings.publicServicesHardwareTitle,
                  items: AppStrings.publicServicesHardwareItems,
                  accent: AppColors.primaryDark,
                ),
                SizedBox(height: AppSpacing.lg),
                _ServicesCategoryCard(
                  icon: Icons.handshake_outlined,
                  title: AppStrings.publicServicesSupportTitle,
                  items: AppStrings.publicServicesSupportItems,
                  accent: AppColors.success,
                  numbered: true,
                ),
                SizedBox(height: AppSpacing.xl),
                const _ClosingBanner(),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _ServicesHero extends StatelessWidget {
  const _ServicesHero();

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 550),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, (1 - value) * 16),
            child: child,
          ),
        );
      },
      child: Material(
        color: AppColors.white,
        elevation: 2,
        shadowColor: AppColors.black.withValues(alpha: 0.08),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xxl),
        ),
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.xl),
          child: Column(
            children: [
              Image.asset(
                Assets.imagesLogo,
                height: AppComponentSize.loginLogo * 0.75,
                fit: BoxFit.contain,
              ),
              SizedBox(height: AppSpacing.md),
              Text(
                AppStrings.publicServicesBrand,
                textAlign: TextAlign.center,
                style: AppTextStyles.title.copyWith(
                  color: AppColors.primaryDark,
                  fontWeight: FontWeight.w800,
                  fontSize: AppFontSize.xxl,
                ),
              ),
              SizedBox(height: AppSpacing.xs),
              Container(
                width: AppSpacing.massive,
                height: 3,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(AppRadius.circle),
                ),
              ),
              SizedBox(height: AppSpacing.lg),
              Text(
                AppStrings.publicServicesWelcome,
                textAlign: TextAlign.center,
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                  fontSize: AppFontSize.md,
                ),
              ),
              SizedBox(height: AppSpacing.sm),
              Text(
                AppStrings.publicServicesIntro,
                textAlign: TextAlign.center,
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.secondaryText,
                  height: 1.55,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ServicesCategoryCard extends StatelessWidget {
  const _ServicesCategoryCard({
    required this.icon,
    required this.title,
    required this.items,
    required this.accent,
    this.numbered = false,
  });

  final IconData icon;
  final String title;
  final List<String> items;
  final Color accent;
  final bool numbered;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      elevation: 1.5,
      shadowColor: AppColors.black.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: AppSpacing.xxxl + AppSpacing.sm,
                  height: AppSpacing.xxxl + AppSpacing.sm,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  child: Icon(icon, color: accent, size: 22),
                ),
                SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles.subtitle.copyWith(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.w800,
                      fontSize: AppFontSize.lg,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: Text(
                    '${items.length}',
                    style: AppTextStyles.subtitle.copyWith(
                      color: accent,
                      fontWeight: FontWeight.w800,
                      fontSize: AppFontSize.sm,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.md),
            Divider(
              color: AppColors.greyLight.withValues(alpha: 0.7),
              height: 1,
            ),
            SizedBox(height: AppSpacing.md),
            ...List.generate(items.length, (index) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: index == items.length - 1 ? 0 : AppSpacing.sm,
                ),
                child: _ServiceItemRow(
                  label: items[index],
                  accent: accent,
                  index: numbered ? index + 1 : null,
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _ServiceItemRow extends StatelessWidget {
  const _ServiceItemRow({
    required this.label,
    required this.accent,
    this.index,
  });

  final String label;
  final Color accent;
  final int? index;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: AppSpacing.xxl + AppSpacing.xs,
          height: AppSpacing.xxl + AppSpacing.xs,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: index != null
              ? Text(
                  '$index',
                  style: AppTextStyles.subtitle.copyWith(
                    color: accent,
                    fontWeight: FontWeight.w800,
                    fontSize: AppFontSize.sm,
                  ),
                )
              : Icon(
                  Icons.check_rounded,
                  color: accent,
                  size: AppIconSize.sm,
                ),
        ),
        SizedBox(width: AppSpacing.md),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(top: AppSpacing.xs),
            child: Text(
              label,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.primaryText,
                height: 1.4,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ClosingBanner extends StatelessWidget {
  const _ClosingBanner();

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.scale(
            scale: 0.96 + (0.04 * value),
            child: child,
          ),
        );
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(AppSpacing.xl),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              AppColors.primaryDark,
              AppColors.primary,
            ],
          ),
        ),
        child: Column(
          children: [
            Icon(
              Icons.rocket_launch_outlined,
              color: AppColors.white.withValues(alpha: 0.95),
              size: AppIconSize.xl,
            ),
            SizedBox(height: AppSpacing.md),
            Text(
              AppStrings.publicServicesClosing,
              textAlign: TextAlign.center,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.white,
                height: 1.55,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
