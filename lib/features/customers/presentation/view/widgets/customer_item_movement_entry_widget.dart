import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:insta_soft_app/core/routing/app_routes.dart';
import 'package:insta_soft_app/core/theme/app_text_styles.dart';
import 'package:insta_soft_app/core/theme/sizes/app_font_siza.dart';
import 'package:insta_soft_app/core/theme/sizes/app_icon_size.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_item_movement_args.dart';

class CustomerItemMovementEntryWidget extends StatelessWidget {
  const CustomerItemMovementEntryWidget({
    super.key,
    required this.customerCode,
  });

  final String customerCode;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      elevation: 1,
      shadowColor: AppColors.black.withValues(alpha: 0.06),
      borderRadius: BorderRadius.circular(AppRadius.lg),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: () => context.push(
          AppRoutes.customerItemMovement,
          extra: CustomerItemMovementArgs(customerCode: customerCode),
        ),
        leading: Text(
          '📦',
          style: TextStyle(fontSize: AppFontSize.xxl),
        ),
        title: Text(
          AppStrings.customerItemMovementTitle,
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w700,
          ),
        ),
        trailing: Icon(
          Icons.chevron_right_rounded,
          color: AppColors.secondaryText,
          size: AppIconSize.xl,
        ),
      ),
    );
  }
}
