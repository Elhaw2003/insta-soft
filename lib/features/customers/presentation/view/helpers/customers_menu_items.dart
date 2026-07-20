import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/routing/app_routes.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';

/// Add a new customers report card here only.
/// Also wire its route in [AppRoutes] + [RouterGenerationConfig].
class CustomersMenuItem {
  const CustomersMenuItem({
    required this.title,
    required this.route,
    required this.icon,
    required this.color,
  });

  final String title;
  final String route;
  final IconData icon;
  final Color color;
}

const List<CustomersMenuItem> customersMenuItems = [
  CustomersMenuItem(
    title: AppStrings.customerBalancesTitle,
    route: AppRoutes.customerBalances,
    icon: Icons.account_balance_wallet_outlined,
    color: AppColors.primary,
  ),
  CustomersMenuItem(
    title: AppStrings.customerDebtorsTitle,
    route: AppRoutes.customerDebtors,
    icon: Icons.person_off_outlined,
    color: AppColors.error,
  ),
  CustomersMenuItem(
    title: AppStrings.customerCreditorsTitle,
    route: AppRoutes.customerCreditors,
    icon: Icons.person_outline,
    color: AppColors.success,
  ),
  CustomersMenuItem(
    title: AppStrings.customerOverCreditTitle,
    route: AppRoutes.customerOverCredit,
    icon: Icons.warning_amber_outlined,
    color: Color(0xFFE65100),
  ),
  CustomersMenuItem(
    title: AppStrings.customerEarningsTitle,
    route: AppRoutes.customerEarnings,
    icon: Icons.trending_up_rounded,
    color: AppColors.success,
  ),
  CustomersMenuItem(
    title: AppStrings.customerStagnantTitle,
    route: AppRoutes.customerStagnant,
    icon: Icons.hourglass_empty_rounded,
    color: AppColors.secondaryText,
  ),
  CustomersMenuItem(
    title: AppStrings.customerTrialBalanceTitle,
    route: AppRoutes.customerTrialBalance,
    icon: Icons.table_chart_outlined,
    color: AppColors.primaryDark,
  ),
];
