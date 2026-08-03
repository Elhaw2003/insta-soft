class AppRoutes {
  AppRoutes._();

  static const String login = '/login';
  static const String publicServices = '/public-services';
  static const String error = '/error';
  static const String home = '/home';
  static const String customersMenu = '/customers';
  static const String suppliersMenu = '/suppliers';
  static const String salesMenu = '/sales';
  static const String salesInvoices = '/sales/invoices';
  static const String salesNet = '/sales/net';
  static const String salesReturns = '/sales/returns';
  static const String salesItemMovement = '/sales/items-movement';
  static const String salesSessions = '/sales/sessions';
  static const String salesSessionDetail = '/sales/sessions/detail';
  static const String purchasesMenu = '/purchases';
  static const String accountsMenu = '/accounts';
  static const String accountsTrialBalance = '/accounts/trial-balance';
  static const String accountsJournalEntries = '/accounts/journal-entries';
  static const String accountsTax = '/accounts/tax';
  static const String accountJournalEntryDetail =
      '/accounts/journal-entries/detail';
  static const String installmentsMenu = '/installments';
  static const String storesMenu = '/stores';
  static const String storesWarehousesMenu = '/stores/warehouses';
  static const String storesItemsMenu = '/stores/items';
  static const String itemSalesTotals = '/stores/items/sales-totals';
  static const String itemSalesTotalsByUnit =
      '/stores/items/sales-totals/by-unit';
  static const String itemPurchaseTotals = '/stores/items/purchase-totals';
  static const String storesAlertsMenu = '/stores/alerts';
  static const String storeInventory = '/stores/warehouses/inventory';
  static const String storeInventoryCost = '/stores/warehouses/inventory-cost';
  static const String storeInventoryPeriod =
      '/stores/warehouses/inventory-period';
  static const String storeInventoryCostPeriod =
      '/stores/warehouses/inventory-cost-period';
  static const String storeMovement = '/stores/warehouses/movement';
  static const String storeMovementCost = '/stores/warehouses/movement-cost';
  static const String storeBalancesByStore =
      '/stores/warehouses/balances-by-store';
  static const String dueInstallments = '/installments/due';
  static const String installmentStatements = '/installments/statements';
  static const String overdueInstallments = '/installments/overdue';
  static const String expectedRevenue = '/installments/expected-revenue';
  static const String activeContracts = '/installments/active-contracts';
  static const String installmentProfit = '/installments/profit';
  static const String guarantors = '/installments/guarantors';
  static const String guarantorDetail =
      '/installments/guarantors/:guarantorCode';

  static String guarantorDetailPath(String guarantorCode) =>
      '/installments/guarantors/$guarantorCode';
  static const String purchaseInvoices = '/purchases/invoices';
  static const String purchaseNet = '/purchases/net';
  static const String purchaseReturnInvoices = '/purchases/returns/invoices';
  static const String purchaseReturnsNet = '/purchases/returns/net';
  static const String purchaseItemMovement = '/purchases/items-movement';
  static const String purchaseReturnItemMovement =
      '/purchases/returns/items-movement';
  static const String purchaseItemTotals = '/purchases/item-totals';
  static const String supplierBalances = '/suppliers/balances';
  static const String supplierDebtors = '/suppliers/debtors';
  static const String supplierCreditors = '/suppliers/creditors';
  static const String supplierOverCredit = '/suppliers/over-credit';
  static const String supplierTrialBalance = '/suppliers/trial-balance';
  static const String supplierAccountMovement = '/suppliers/account-movement';
  static const String supplierItemMovement = '/suppliers/item-movement';
  static const String supplierSingleItemMovement =
      '/suppliers/item-movement/single';
  static const String supplierLifecycle = '/suppliers/lifecycle';
  static const String customerBalances = '/customers/balances';
  static const String customerDebtors = '/customers/debtors';
  static const String customerCreditors = '/customers/creditors';
  static const String customerOverCredit = '/customers/over-credit';
  static const String customerEarnings = '/customers/earnings';
  static const String customerStagnant = '/customers/stagnant';
  static const String customerTrialBalance = '/customers/trial-balance';
  static const String customerDetails = '/customers/details';
  static const String customerAccountMovement = '/customers/account-movement';
  static const String customerItemMovement = '/customers/item-movement';
  static const String customerSingleItemMovement =
      '/customers/item-movement/single';
  static const String customerLifecycle = '/customers/lifecycle';
}
