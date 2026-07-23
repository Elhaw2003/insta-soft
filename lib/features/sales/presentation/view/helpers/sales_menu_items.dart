import 'package:insta_soft_app/core/routing/app_routes.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';

/// Add a new sales report here only.
/// Also wire its route in [AppRoutes] + [RouterGenerationConfig] when ready.
class SalesMenuItem {
  const SalesMenuItem({
    required this.title,
    required this.emoji,
    this.route,
  });

  final String title;
  final String emoji;
  final String? route;
}

const List<SalesMenuItem> salesMenuItems = [
  SalesMenuItem(
    title: AppStrings.salesInvoicesTitle,
    emoji: '🧾',
    route: AppRoutes.salesInvoices,
  ),
  SalesMenuItem(
    title: AppStrings.salesSummaryTitle,
    emoji: '📊',
  ),
  SalesMenuItem(
    title: AppStrings.salesNetTitle,
    emoji: '💵',
    route: AppRoutes.salesNet,
  ),
  SalesMenuItem(
    title: AppStrings.salesReturnsTitle,
    emoji: '↩️',
    route: AppRoutes.salesReturns,
  ),
  SalesMenuItem(
    title: AppStrings.salesItemMovementTitle,
    emoji: '📦',
    route: AppRoutes.salesItemMovement,
  ),
  SalesMenuItem(
    title: AppStrings.salesShiftsTitle,
    emoji: '👤',
    route: AppRoutes.salesSessions,
  ),
  SalesMenuItem(
    title: AppStrings.salesDeletedItemsTitle,
    emoji: '🗑️',
  ),
];
