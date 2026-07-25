import 'package:insta_soft_app/core/routing/app_routes.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';

/// Add a new purchases report here only when its endpoint is ready.
class PurchasesMenuItem {
  const PurchasesMenuItem({
    required this.title,
    required this.emoji,
    this.route,
  });

  final String title;
  final String emoji;
  final String? route;
}

const List<PurchasesMenuItem> purchasesMenuItems = [
  PurchasesMenuItem(
    title: AppStrings.purchaseInvoicesTitle,
    emoji: '🧾',
    route: AppRoutes.purchaseInvoices,
  ),
  PurchasesMenuItem(
    title: AppStrings.purchaseNetTitle,
    emoji: '💵',
    route: AppRoutes.purchaseNet,
  ),
  PurchasesMenuItem(
    title: AppStrings.purchaseReturnInvoicesTitle,
    emoji: '↩️',
    route: AppRoutes.purchaseReturnInvoices,
  ),
  PurchasesMenuItem(
    title: AppStrings.purchaseReturnsNetTitle,
    emoji: '📊',
    route: AppRoutes.purchaseReturnsNet,
  ),
  PurchasesMenuItem(
    title: AppStrings.purchaseItemMovementTitle,
    emoji: '📦',
    route: AppRoutes.purchaseItemMovement,
  ),
  PurchasesMenuItem(
    title: AppStrings.purchaseReturnItemMovementTitle,
    emoji: '📤',
    route: AppRoutes.purchaseReturnItemMovement,
  ),
  PurchasesMenuItem(
    title: AppStrings.purchaseItemTotalsTitle,
    emoji: '🧮',
    route: AppRoutes.purchaseItemTotals,
  ),
];
