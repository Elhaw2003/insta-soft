import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/routing/app_routes.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';

class StoresReportMenuItem {
  const StoresReportMenuItem({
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

class StoresReportMenuSection {
  const StoresReportMenuSection({
    required this.header,
    required this.items,
  });

  final String header;
  final List<StoresReportMenuItem> items;
}

const List<StoresReportMenuSection> storesWarehousesMenuSections = [
  StoresReportMenuSection(
    header: AppStrings.storesInventorySection,
    items: [
      StoresReportMenuItem(
        title: AppStrings.storeInventoryTitle,
        subtitle: AppStrings.storeInventorySubtitle,
        icon: Icons.inventory_2_outlined,
        route: AppRoutes.storeInventory,
      ),
      StoresReportMenuItem(
        title: AppStrings.storeInventoryCostTitle,
        subtitle: AppStrings.storeInventoryCostSubtitle,
        icon: Icons.payments_outlined,
        route: AppRoutes.storeInventoryCost,
      ),
      StoresReportMenuItem(
        title: AppStrings.storeInventoryPeriodTitle,
        subtitle: AppStrings.storeInventoryPeriodSubtitle,
        icon: Icons.date_range_outlined,
        route: AppRoutes.storeInventoryPeriod,
      ),
      StoresReportMenuItem(
        title: AppStrings.storeInventoryCostPeriodTitle,
        subtitle: AppStrings.storeInventoryCostPeriodSubtitle,
        icon: Icons.calendar_month_outlined,
        route: AppRoutes.storeInventoryCostPeriod,
      ),
    ],
  ),
  StoresReportMenuSection(
    header: AppStrings.storesMovementSection,
    items: [
      StoresReportMenuItem(
        title: AppStrings.storeMovementTitle,
        subtitle: AppStrings.storeMovementSubtitle,
        icon: Icons.swap_horiz_outlined,
        route: AppRoutes.storeMovement,
      ),
      StoresReportMenuItem(
        title: AppStrings.storeMovementCostTitle,
        subtitle: AppStrings.storeMovementCostSubtitle,
        icon: Icons.currency_exchange_outlined,
        route: AppRoutes.storeMovementCost,
      ),
    ],
  ),
  StoresReportMenuSection(
    header: AppStrings.storesBalancesSection,
    items: [
      StoresReportMenuItem(
        title: AppStrings.storeBalancesByStoreTitle,
        subtitle: AppStrings.storeBalancesByStoreSubtitle,
        icon: Icons.warehouse_outlined,
        route: AppRoutes.storeBalancesByStore,
      ),
    ],
  ),
];
