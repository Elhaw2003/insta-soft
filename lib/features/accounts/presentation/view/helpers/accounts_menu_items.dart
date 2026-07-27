import 'package:insta_soft_app/core/routing/app_routes.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';

/// Add a new accounts report here only when its endpoint is ready.
class AccountsMenuItem {
  const AccountsMenuItem({
    required this.title,
    required this.emoji,
    this.route,
  });

  final String title;
  final String emoji;
  final String? route;
}

const List<AccountsMenuItem> accountsMenuItems = [
  AccountsMenuItem(
    title: AppStrings.accountTrialBalanceTitle,
    emoji: '⚖️',
    route: AppRoutes.accountsTrialBalance,
  ),
  AccountsMenuItem(
    title: AppStrings.accountJournalEntriesTitle,
    emoji: '📘',
    route: AppRoutes.accountsJournalEntries,
  ),
  AccountsMenuItem(
    title: AppStrings.taxReportTitle,
    emoji: '🧾',
    route: AppRoutes.accountsTax,
  ),
];
