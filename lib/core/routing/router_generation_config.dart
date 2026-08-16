import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:insta_soft_app/core/di.dart';
import 'package:insta_soft_app/core/routing/app_routes.dart';
import 'package:insta_soft_app/core/routing/error_route_screen.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/accounts/data/models/journal_entry_model.dart';
import 'package:insta_soft_app/features/accounts/presentation/cubit/accounts_cubit.dart';
import 'package:insta_soft_app/features/accounts/presentation/view/account_trial_balance_screen.dart';
import 'package:insta_soft_app/features/accounts/presentation/view/accounts_menu_screen.dart';
import 'package:insta_soft_app/features/accounts/presentation/view/journal_entries_screen.dart';
import 'package:insta_soft_app/features/accounts/presentation/view/journal_entry_detail_screen.dart';
import 'package:insta_soft_app/features/accounts/presentation/view/tax_report_screen.dart';
import 'package:insta_soft_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:insta_soft_app/features/customers/presentation/cubit/customer_balances_cubit.dart';
import 'package:insta_soft_app/features/customers/presentation/view/customer_account_movement_screen.dart';
import 'package:insta_soft_app/features/customers/presentation/view/customer_balances_screen.dart';
import 'package:insta_soft_app/features/customers/presentation/view/customer_details_screen.dart';
import 'package:insta_soft_app/features/customers/presentation/view/customer_earnings_screen.dart';
import 'package:insta_soft_app/features/customers/presentation/view/customer_item_movement_screen.dart';
import 'package:insta_soft_app/features/customers/presentation/view/customer_lifecycle_screen.dart';
import 'package:insta_soft_app/features/customers/presentation/view/customer_stagnant_screen.dart';
import 'package:insta_soft_app/features/customers/presentation/view/customer_trial_balance_screen.dart';
import 'package:insta_soft_app/features/customers/presentation/view/customers_menu_screen.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_details_args.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_item_movement_args.dart';
import 'package:insta_soft_app/features/customers/presentation/view/helpers/customer_lifecycle_args.dart';
import 'package:insta_soft_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:insta_soft_app/features/home/presentation/view/home_screen.dart';
import 'package:insta_soft_app/features/installments/presentation/cubit/installments_cubit.dart';
import 'package:insta_soft_app/features/installments/presentation/view/active_contracts_screen.dart';
import 'package:insta_soft_app/features/installments/presentation/view/due_installments_screen.dart';
import 'package:insta_soft_app/features/installments/presentation/view/expected_revenue_screen.dart';
import 'package:insta_soft_app/features/installments/presentation/view/guarantor_detail_screen.dart';
import 'package:insta_soft_app/features/installments/presentation/view/guarantors_screen.dart';
import 'package:insta_soft_app/features/installments/presentation/view/installment_profit_screen.dart';
import 'package:insta_soft_app/features/installments/presentation/view/installment_statements_screen.dart';
import 'package:insta_soft_app/features/installments/presentation/view/installments_menu_screen.dart';
import 'package:insta_soft_app/features/installments/presentation/view/overdue_installments_screen.dart';
import 'package:insta_soft_app/features/auth/presentation/view/login_screen.dart';
import 'package:insta_soft_app/features/auth/presentation/view/public_services_screen.dart';
import 'package:insta_soft_app/features/purchases/presentation/cubit/purchases_cubit.dart';
import 'package:insta_soft_app/features/purchases/presentation/view/purchase_invoices_screen.dart';
import 'package:insta_soft_app/features/purchases/presentation/view/purchase_item_movement_screen.dart';
import 'package:insta_soft_app/features/purchases/presentation/view/purchase_item_totals_screen.dart';
import 'package:insta_soft_app/features/purchases/presentation/view/purchase_net_screen.dart';
import 'package:insta_soft_app/features/purchases/presentation/view/purchase_return_invoices_screen.dart';
import 'package:insta_soft_app/features/purchases/presentation/view/purchase_return_item_movement_screen.dart';
import 'package:insta_soft_app/features/purchases/presentation/view/purchase_returns_net_screen.dart';
import 'package:insta_soft_app/features/purchases/presentation/view/purchases_menu_screen.dart';
import 'package:insta_soft_app/features/sales/presentation/cubit/sales_cubit.dart';
import 'package:insta_soft_app/features/sales/presentation/view/sales_invoices_screen.dart';
import 'package:insta_soft_app/features/sales/presentation/view/sales_item_movement_screen.dart';
import 'package:insta_soft_app/features/sales/presentation/view/sales_menu_screen.dart';
import 'package:insta_soft_app/features/sales/presentation/view/sales_net_screen.dart';
import 'package:insta_soft_app/features/sales/presentation/view/sales_returns_screen.dart';
import 'package:insta_soft_app/features/sales/presentation/view/sales_session_detail_screen.dart';
import 'package:insta_soft_app/features/sales/presentation/view/sales_sessions_screen.dart';
import 'package:insta_soft_app/features/stores/presentation/cubit/stores_cubit.dart';
import 'package:insta_soft_app/features/stores/presentation/view/item_purchase_totals_screen.dart';
import 'package:insta_soft_app/features/stores/presentation/view/item_sales_totals_by_unit_screen.dart';
import 'package:insta_soft_app/features/stores/presentation/view/item_sales_totals_screen.dart';
import 'package:insta_soft_app/features/stores/presentation/view/store_balances_by_store_screen.dart';
import 'package:insta_soft_app/features/stores/presentation/view/store_inventory_cost_period_screen.dart';
import 'package:insta_soft_app/features/stores/presentation/view/store_inventory_cost_screen.dart';
import 'package:insta_soft_app/features/stores/presentation/view/store_inventory_period_screen.dart';
import 'package:insta_soft_app/features/stores/presentation/view/store_inventory_screen.dart';
import 'package:insta_soft_app/features/stores/presentation/view/store_movement_cost_screen.dart';
import 'package:insta_soft_app/features/stores/presentation/view/store_movement_screen.dart';
import 'package:insta_soft_app/features/stores/presentation/view/stores_items_menu_screen.dart';
import 'package:insta_soft_app/features/stores/presentation/view/stores_menu_screen.dart';
import 'package:insta_soft_app/features/stores/presentation/view/stores_sub_menu_screen.dart';
import 'package:insta_soft_app/features/stores/presentation/view/stores_warehouses_menu_screen.dart';
import 'package:insta_soft_app/features/suppliers/presentation/cubit/supplier_balances_cubit.dart';
import 'package:insta_soft_app/features/suppliers/presentation/view/helpers/supplier_item_movement_args.dart';
import 'package:insta_soft_app/features/suppliers/presentation/view/helpers/supplier_lifecycle_args.dart';
import 'package:insta_soft_app/features/suppliers/presentation/view/supplier_account_movement_screen.dart';
import 'package:insta_soft_app/features/suppliers/presentation/view/supplier_balances_screen.dart';
import 'package:insta_soft_app/features/suppliers/presentation/view/supplier_item_movement_screen.dart';
import 'package:insta_soft_app/features/suppliers/presentation/view/supplier_lifecycle_screen.dart';
import 'package:insta_soft_app/features/suppliers/presentation/view/supplier_trial_balance_screen.dart';
import 'package:insta_soft_app/features/suppliers/presentation/view/suppliers_menu_screen.dart';

class RouterGenerationConfig {
  RouterGenerationConfig._();

  static GoRouter router({required bool isLoggedIn}) {
    return GoRouter(
      initialLocation: isLoggedIn ? AppRoutes.home : AppRoutes.login,
      routes: [
        GoRoute(
          path: AppRoutes.login,
          name: AppRoutes.login,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<AuthCubit>(),
            child: const LoginScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.publicServices,
          name: AppRoutes.publicServices,
          builder: (context, state) => const PublicServicesScreen(),
        ),
        GoRoute(
          path: AppRoutes.home,
          name: AppRoutes.home,
          builder: (context, state) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => sl<HomeCubit>()),
              BlocProvider(create: (_) => sl<AuthCubit>()),
            ],
            child: const HomeScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.customersMenu,
          name: AppRoutes.customersMenu,
          builder: (context, state) => const CustomersMenuScreen(),
        ),
        GoRoute(
          path: AppRoutes.suppliersMenu,
          name: AppRoutes.suppliersMenu,
          builder: (context, state) => const SuppliersMenuScreen(),
        ),
        GoRoute(
          path: AppRoutes.salesMenu,
          name: AppRoutes.salesMenu,
          builder: (context, state) => const SalesMenuScreen(),
        ),
        GoRoute(
          path: AppRoutes.purchasesMenu,
          name: AppRoutes.purchasesMenu,
          builder: (context, state) => const PurchasesMenuScreen(),
        ),
        GoRoute(
          path: AppRoutes.accountsMenu,
          name: AppRoutes.accountsMenu,
          builder: (context, state) => const AccountsMenuScreen(),
        ),
        GoRoute(
          path: AppRoutes.installmentsMenu,
          name: AppRoutes.installmentsMenu,
          builder: (context, state) => const InstallmentsMenuScreen(),
        ),
        GoRoute(
          path: AppRoutes.storesMenu,
          name: AppRoutes.storesMenu,
          builder: (context, state) => const StoresMenuScreen(),
        ),
        GoRoute(
          path: AppRoutes.storesWarehousesMenu,
          name: AppRoutes.storesWarehousesMenu,
          builder: (context, state) => const StoresWarehousesMenuScreen(),
        ),
        GoRoute(
          path: AppRoutes.storeInventory,
          name: AppRoutes.storeInventory,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<StoresCubit>(),
            child: const StoreInventoryScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.storeInventoryCost,
          name: AppRoutes.storeInventoryCost,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<StoresCubit>(),
            child: const StoreInventoryCostScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.storeInventoryPeriod,
          name: AppRoutes.storeInventoryPeriod,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<StoresCubit>(),
            child: const StoreInventoryPeriodScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.storeInventoryCostPeriod,
          name: AppRoutes.storeInventoryCostPeriod,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<StoresCubit>(),
            child: const StoreInventoryCostPeriodScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.storeMovement,
          name: AppRoutes.storeMovement,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<StoresCubit>(),
            child: const StoreMovementScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.storeMovementCost,
          name: AppRoutes.storeMovementCost,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<StoresCubit>(),
            child: const StoreMovementCostScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.storeBalancesByStore,
          name: AppRoutes.storeBalancesByStore,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<StoresCubit>(),
            child: const StoreBalancesByStoreScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.storesItemsMenu,
          name: AppRoutes.storesItemsMenu,
          builder: (context, state) => const StoresItemsMenuScreen(),
        ),
        GoRoute(
          path: AppRoutes.itemSalesTotals,
          name: AppRoutes.itemSalesTotals,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<StoresCubit>(),
            child: const ItemSalesTotalsScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.itemSalesTotalsByUnit,
          name: AppRoutes.itemSalesTotalsByUnit,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<StoresCubit>(),
            child: const ItemSalesTotalsByUnitScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.itemPurchaseTotals,
          name: AppRoutes.itemPurchaseTotals,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<StoresCubit>(),
            child: const ItemPurchaseTotalsScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.storesAlertsMenu,
          name: AppRoutes.storesAlertsMenu,
          builder: (context, state) => const StoresSubMenuScreen(
            title: AppStrings.storesAlertsMenuTitle,
            emptyMessage: AppStrings.noStoresAlertsReportsYet,
          ),
        ),
        GoRoute(
          path: AppRoutes.dueInstallments,
          name: AppRoutes.dueInstallments,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<InstallmentsCubit>(),
            child: const DueInstallmentsScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.installmentStatements,
          name: AppRoutes.installmentStatements,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<InstallmentsCubit>(),
            child: const InstallmentStatementsScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.overdueInstallments,
          name: AppRoutes.overdueInstallments,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<InstallmentsCubit>(),
            child: const OverdueInstallmentsScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.expectedRevenue,
          name: AppRoutes.expectedRevenue,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<InstallmentsCubit>(),
            child: const ExpectedRevenueScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.activeContracts,
          name: AppRoutes.activeContracts,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<InstallmentsCubit>(),
            child: const ActiveContractsScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.installmentProfit,
          name: AppRoutes.installmentProfit,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<InstallmentsCubit>(),
            child: const InstallmentProfitScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.guarantors,
          name: AppRoutes.guarantors,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<InstallmentsCubit>(),
            child: const GuarantorsScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.guarantorDetail,
          name: AppRoutes.guarantorDetail,
          builder: (context, state) {
            final guarantorCode =
                state.pathParameters['guarantorCode'] ?? '';
            return BlocProvider(
              create: (_) => sl<InstallmentsCubit>(),
              child: GuarantorDetailScreen(guarantorCode: guarantorCode),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.accountsTrialBalance,
          name: AppRoutes.accountsTrialBalance,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<AccountsCubit>(),
            child: const AccountTrialBalanceScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.accountsJournalEntries,
          name: AppRoutes.accountsJournalEntries,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<AccountsCubit>(),
            child: const JournalEntriesScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.accountsTax,
          name: AppRoutes.accountsTax,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<AccountsCubit>(),
            child: const TaxReportScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.accountJournalEntryDetail,
          name: AppRoutes.accountJournalEntryDetail,
          builder: (context, state) {
            final entry = state.extra is JournalEntryModel
                ? state.extra as JournalEntryModel
                : const JournalEntryModel(
                    entryCode: '',
                    entryType: '',
                    entryDatetime: '',
                    lines: [],
                  );
            return JournalEntryDetailScreen(entry: entry);
          },
        ),
        GoRoute(
          path: AppRoutes.purchaseInvoices,
          name: AppRoutes.purchaseInvoices,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<PurchasesCubit>(),
            child: const PurchaseInvoicesScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.purchaseNet,
          name: AppRoutes.purchaseNet,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<PurchasesCubit>(),
            child: const PurchaseNetScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.purchaseReturnInvoices,
          name: AppRoutes.purchaseReturnInvoices,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<PurchasesCubit>(),
            child: const PurchaseReturnInvoicesScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.purchaseReturnsNet,
          name: AppRoutes.purchaseReturnsNet,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<PurchasesCubit>(),
            child: const PurchaseReturnsNetScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.purchaseItemMovement,
          name: AppRoutes.purchaseItemMovement,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<PurchasesCubit>(),
            child: const PurchaseItemMovementScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.purchaseReturnItemMovement,
          name: AppRoutes.purchaseReturnItemMovement,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<PurchasesCubit>(),
            child: const PurchaseReturnItemMovementScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.purchaseItemTotals,
          name: AppRoutes.purchaseItemTotals,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<PurchasesCubit>(),
            child: const PurchaseItemTotalsScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.salesInvoices,
          name: AppRoutes.salesInvoices,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<SalesCubit>(),
            child: const SalesInvoicesScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.salesNet,
          name: AppRoutes.salesNet,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<SalesCubit>(),
            child: const SalesNetScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.salesReturns,
          name: AppRoutes.salesReturns,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<SalesCubit>(),
            child: const SalesReturnsScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.salesItemMovement,
          name: AppRoutes.salesItemMovement,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<SalesCubit>(),
            child: const SalesItemMovementScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.salesSessions,
          name: AppRoutes.salesSessions,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<SalesCubit>(),
            child: const SalesSessionsScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.salesSessionDetail,
          name: AppRoutes.salesSessionDetail,
          builder: (context, state) {
            final sessionNum = state.extra as String? ?? '';
            return BlocProvider(
              create: (_) => sl<SalesCubit>(),
              child: SalesSessionDetailScreen(sessionNum: sessionNum),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.supplierBalances,
          name: AppRoutes.supplierBalances,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<SupplierBalancesCubit>(),
            child: SupplierBalancesScreen(
              title: AppStrings.supplierBalancesTitle,
              onLoad: (cubit, {bool forceRefresh = false}) =>
                  cubit.loadSupplierBalances(forceRefresh: forceRefresh),
            ),
          ),
        ),
        GoRoute(
          path: AppRoutes.supplierDebtors,
          name: AppRoutes.supplierDebtors,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<SupplierBalancesCubit>(),
            child: SupplierBalancesScreen(
              title: AppStrings.supplierDebtorsTitle,
              onLoad: (cubit, {bool forceRefresh = false}) =>
                  cubit.loadSupplierDebtors(forceRefresh: forceRefresh),
            ),
          ),
        ),
        GoRoute(
          path: AppRoutes.supplierCreditors,
          name: AppRoutes.supplierCreditors,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<SupplierBalancesCubit>(),
            child: SupplierBalancesScreen(
              title: AppStrings.supplierCreditorsTitle,
              onLoad: (cubit, {bool forceRefresh = false}) =>
                  cubit.loadSupplierCreditors(forceRefresh: forceRefresh),
            ),
          ),
        ),
        GoRoute(
          path: AppRoutes.supplierOverCredit,
          name: AppRoutes.supplierOverCredit,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<SupplierBalancesCubit>(),
            child: SupplierBalancesScreen(
              title: AppStrings.supplierOverCreditTitle,
              onLoad: (cubit, {bool forceRefresh = false}) =>
                  cubit.loadSupplierOverCredit(forceRefresh: forceRefresh),
            ),
          ),
        ),
        GoRoute(
          path: AppRoutes.supplierTrialBalance,
          name: AppRoutes.supplierTrialBalance,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<SupplierBalancesCubit>(),
            child: const SupplierTrialBalanceScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.supplierAccountMovement,
          name: AppRoutes.supplierAccountMovement,
          builder: (context, state) {
            final supplierCode = state.extra as String? ?? '';
            return BlocProvider(
              create: (_) => sl<SupplierBalancesCubit>(),
              child: SupplierAccountMovementScreen(supplierCode: supplierCode),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.supplierItemMovement,
          name: AppRoutes.supplierItemMovement,
          builder: (context, state) {
            final args = state.extra is SupplierItemMovementArgs
                ? state.extra as SupplierItemMovementArgs
                : const SupplierItemMovementArgs(supplierCode: '');
            return BlocProvider(
              create: (_) => sl<SupplierBalancesCubit>(),
              child: SupplierItemMovementScreen(args: args),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.supplierSingleItemMovement,
          name: AppRoutes.supplierSingleItemMovement,
          builder: (context, state) {
            final args = state.extra is SupplierItemMovementArgs
                ? state.extra as SupplierItemMovementArgs
                : const SupplierItemMovementArgs(supplierCode: '');
            return BlocProvider(
              create: (_) => sl<SupplierBalancesCubit>(),
              child: SupplierItemMovementScreen(args: args),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.supplierLifecycle,
          name: AppRoutes.supplierLifecycle,
          builder: (context, state) {
            final args = state.extra is SupplierLifecycleArgs
                ? state.extra as SupplierLifecycleArgs
                : const SupplierLifecycleArgs(supplierCode: '', itemCode: '');
            return BlocProvider(
              create: (_) => sl<SupplierBalancesCubit>(),
              child: SupplierLifecycleScreen(args: args),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.customerBalances,
          name: AppRoutes.customerBalances,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<CustomerBalancesCubit>(),
            child: CustomerBalancesScreen(
              title: AppStrings.customerBalancesTitle,
              onLoad: (cubit, {bool forceRefresh = false}) =>
                  cubit.loadCustomerBalances(forceRefresh: forceRefresh),
            ),
          ),
        ),
        GoRoute(
          path: AppRoutes.customerDebtors,
          name: AppRoutes.customerDebtors,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<CustomerBalancesCubit>(),
            child: CustomerBalancesScreen(
              title: AppStrings.customerDebtorsTitle,
              onLoad: (cubit, {bool forceRefresh = false}) =>
                  cubit.loadCustomerDebtors(forceRefresh: forceRefresh),
            ),
          ),
        ),
        GoRoute(
          path: AppRoutes.customerCreditors,
          name: AppRoutes.customerCreditors,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<CustomerBalancesCubit>(),
            child: CustomerBalancesScreen(
              title: AppStrings.customerCreditorsTitle,
              onLoad: (cubit, {bool forceRefresh = false}) =>
                  cubit.loadCustomerCreditors(forceRefresh: forceRefresh),
            ),
          ),
        ),
        GoRoute(
          path: AppRoutes.customerOverCredit,
          name: AppRoutes.customerOverCredit,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<CustomerBalancesCubit>(),
            child: CustomerBalancesScreen(
              title: AppStrings.customerOverCreditTitle,
              onLoad: (cubit, {bool forceRefresh = false}) =>
                  cubit.loadCustomerOverCredit(forceRefresh: forceRefresh),
            ),
          ),
        ),
        GoRoute(
          path: AppRoutes.customerEarnings,
          name: AppRoutes.customerEarnings,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<CustomerBalancesCubit>(),
            child: const CustomerEarningsScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.customerStagnant,
          name: AppRoutes.customerStagnant,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<CustomerBalancesCubit>(),
            child: const CustomerStagnantScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.customerTrialBalance,
          name: AppRoutes.customerTrialBalance,
          builder: (context, state) => BlocProvider(
            create: (_) => sl<CustomerBalancesCubit>(),
            child: const CustomerTrialBalanceScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.customerDetails,
          name: AppRoutes.customerDetails,
          builder: (context, state) {
            final args = state.extra is CustomerDetailsArgs
                ? state.extra as CustomerDetailsArgs
                : CustomerDetailsArgs(
                    customerCode: state.extra as String? ?? '',
                  );
            return BlocProvider(
              create: (_) => sl<CustomerBalancesCubit>(),
              child: CustomerDetailsScreen(
                customerCode: args.customerCode,
                phone: args.phone,
              ),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.customerAccountMovement,
          name: AppRoutes.customerAccountMovement,
          builder: (context, state) {
            final customerCode = state.extra as String? ?? '';
            return BlocProvider(
              create: (_) => sl<CustomerBalancesCubit>(),
              child: CustomerAccountMovementScreen(customerCode: customerCode),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.customerItemMovement,
          name: AppRoutes.customerItemMovement,
          builder: (context, state) {
            final args = state.extra is CustomerItemMovementArgs
                ? state.extra as CustomerItemMovementArgs
                : CustomerItemMovementArgs(
                    customerCode: state.extra as String? ?? '',
                  );
            return BlocProvider(
              create: (_) => sl<CustomerBalancesCubit>(),
              child: CustomerItemMovementScreen(args: args),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.customerSingleItemMovement,
          name: AppRoutes.customerSingleItemMovement,
          builder: (context, state) {
            final args = state.extra is CustomerItemMovementArgs
                ? state.extra as CustomerItemMovementArgs
                : const CustomerItemMovementArgs(customerCode: '');
            return BlocProvider(
              create: (_) => sl<CustomerBalancesCubit>(),
              child: CustomerItemMovementScreen(args: args),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.customerLifecycle,
          name: AppRoutes.customerLifecycle,
          builder: (context, state) {
            final args = state.extra is CustomerLifecycleArgs
                ? state.extra as CustomerLifecycleArgs
                : const CustomerLifecycleArgs(customerCode: '', itemCode: '');
            return BlocProvider(
              create: (_) => sl<CustomerBalancesCubit>(),
              child: CustomerLifecycleScreen(args: args),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.error,
          name: AppRoutes.error,
          builder: (context, state) {
            final error = state.extra is String ? state.extra as String : null;
            return ErrorRouteScreen(error: error);
          },
        ),
      ],
      errorBuilder: (context, state) =>
          ErrorRouteScreen(error: state.error?.toString()),
    );
  }
}
