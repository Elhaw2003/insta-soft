import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/routing/app_routes.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';

/// Add a new suppliers report card here only.
/// Also wire its route in [AppRoutes] + [RouterGenerationConfig].
class SuppliersMenuItem {
  const SuppliersMenuItem({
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

const List<SuppliersMenuItem> suppliersMenuItems = [
  SuppliersMenuItem(
    title: AppStrings.supplierBalancesTitle,
    route: AppRoutes.supplierBalances,
    icon: Icons.account_balance_wallet_outlined,
    color: AppColors.primary,
  ),
];
