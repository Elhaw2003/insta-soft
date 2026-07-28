import 'package:insta_soft_app/core/routing/app_routes.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';

/// Add a new installments report here only when its endpoint is ready.
class InstallmentsMenuItem {
  const InstallmentsMenuItem({
    required this.title,
    required this.emoji,
    this.route,
  });

  final String title;
  final String emoji;
  final String? route;
}

const List<InstallmentsMenuItem> installmentsMenuItems = [
  InstallmentsMenuItem(
    title: AppStrings.dueInstallmentsTitle,
    emoji: '📅',
    route: AppRoutes.dueInstallments,
  ),
  InstallmentsMenuItem(
    title: AppStrings.installmentStatementsTitle,
    emoji: '📄',
    route: AppRoutes.installmentStatements,
  ),
  InstallmentsMenuItem(
    title: AppStrings.overdueInstallmentsTitle,
    emoji: '⚠️',
    route: AppRoutes.overdueInstallments,
  ),
  InstallmentsMenuItem(
    title: AppStrings.expectedRevenueTitle,
    emoji: '📈',
    route: AppRoutes.expectedRevenue,
  ),
  InstallmentsMenuItem(
    title: AppStrings.activeContractsTitle,
    emoji: '📋',
    route: AppRoutes.activeContracts,
  ),
  InstallmentsMenuItem(
    title: AppStrings.installmentProfitTitle,
    emoji: '💰',
    route: AppRoutes.installmentProfit,
  ),
  InstallmentsMenuItem(
    title: AppStrings.guarantorsReportTitle,
    emoji: '🤝',
    route: AppRoutes.guarantors,
  ),
];
