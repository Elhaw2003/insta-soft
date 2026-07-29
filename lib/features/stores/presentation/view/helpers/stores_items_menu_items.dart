import 'package:flutter/material.dart';
import 'package:insta_soft_app/core/routing/app_routes.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/stores/presentation/view/helpers/stores_warehouses_menu_items.dart';

const List<StoresReportMenuSection> storesItemsMenuSections = [
  StoresReportMenuSection(
    header: AppStrings.storesItemsMenuTitle,
    items: [
      StoresReportMenuItem(
        title: AppStrings.itemSalesTotalsTitle,
        subtitle: AppStrings.itemSalesTotalsSubtitle,
        icon: Icons.point_of_sale_outlined,
        route: AppRoutes.itemSalesTotals,
      ),
    ],
  ),
];
