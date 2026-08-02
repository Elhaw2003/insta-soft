import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/routing/app_routes.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';

class StoresCategoryItem {
  const StoresCategoryItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
}

const List<StoresCategoryItem> storesCategoryItems = [
  StoresCategoryItem(
    title: AppStrings.storesWarehousesCategoryTitle,
    subtitle: AppStrings.storesWarehousesCategorySubtitle,
    icon: Icons.warehouse_rounded,
    route: AppRoutes.storesWarehousesMenu,
  ),
  StoresCategoryItem(
    title: AppStrings.storesItemsCategoryTitle,
    subtitle: AppStrings.storesItemsCategorySubtitle,
    icon: Icons.inventory_2_rounded,
    route: AppRoutes.storesItemsMenu,
  ),
  StoresCategoryItem(
    title: AppStrings.storesAlertsCategoryTitle,
    subtitle: AppStrings.storesAlertsCategorySubtitle,
    icon: Icons.notifications_active_rounded,
    route: AppRoutes.storesAlertsMenu,
  ),
];
