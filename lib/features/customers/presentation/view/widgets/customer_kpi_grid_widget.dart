import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_durations.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_icon_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/theme/sizes/app_spacing.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';

class CustomerKpiGridWidget extends StatelessWidget {
  const CustomerKpiGridWidget({
    super.key,
    required this.title,
    required this.items,
  });

  final String title;
  final List<CustomerKpiItem> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: AppSpacing.md),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: AppSpacing.md,
            mainAxisSpacing: AppSpacing.md,
            childAspectRatio: 1.35,
          ),
          itemBuilder: (context, index) {
            final item = items[index];
            return TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: AppDurations.slow,
              curve: Curves.easeOut,
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.scale(
                    scale: 0.96 + (0.04 * value),
                    child: child,
                  ),
                );
              },
              child: Material(
                color: AppColors.white,
                elevation: 1,
                shadowColor: AppColors.black.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(AppRadius.lg),
                child: Padding(
                  padding: EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              item.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.subtitle.copyWith(
                                color: AppColors.secondaryText,
                                fontSize: AppFontSize.sm,
                              ),
                            ),
                          ),
                          if (item.trend != null)
                            Icon(
                              _trendIcon(item.trend!),
                              size: AppIconSize.md,
                              color: _trendColor(item.trend!),
                            ),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        item.value.toStringAsFixed(2),
                        style: AppTextStyles.title.copyWith(
                          color: AppColors.primaryDark,
                          fontSize: AppFontSize.xl,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  IconData _trendIcon(String value) {
    switch (value) {
      case 'up':
        return Icons.arrow_upward_rounded;
      case 'down':
        return Icons.arrow_downward_rounded;
      default:
        return Icons.horizontal_rule_rounded;
    }
  }

  Color _trendColor(String value) {
    switch (value) {
      case 'up':
        return AppColors.success;
      case 'down':
        return AppColors.error;
      default:
        return AppColors.secondaryText;
    }
  }
}

class CustomerKpiItem {
  const CustomerKpiItem({
    required this.label,
    required this.value,
    this.trend,
  });

  final String label;
  final num value;
  final String? trend;
}
