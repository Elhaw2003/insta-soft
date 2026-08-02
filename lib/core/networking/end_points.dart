class EndPoints {
  EndPoints._();

  //   static String get baseUrl => "http://192.168.1.3:8000/api/";
  static String get baseUrl => "http://192.168.1.63:8000/api/";

  static const String login = 'login';
  static const String logout = 'logout';
  static const String reportsCatalog = 'reports/catalog';
  static const String customerBalances = 'reports/customers/balances';
  static const String customerDebtors = 'reports/customers/balances/debtors';
  static const String customerCreditors =
      'reports/customers/balances/creditors';
  static const String customerOverCredit =
      'reports/customers/balances/over-credit';
  static const String customerEarnings = 'reports/customers/earnings';
  static const String customerStagnant = 'reports/customers/stagnant';
  static const String customerTrialBalance = 'reports/customers/trial-balance';
  static String customerAccountMovement(String code) =>
      'reports/customers/$code/account-movement';
  static String customerItemMovement(String code) =>
      'reports/customers/$code/item-movement';
  static String customerItemMovementByItem(String code, String itemCode) =>
      'reports/customers/$code/items/$itemCode/movement';
  static const String customerLifecycle = 'reports/customers/lifecycle';
  static const String supplierBalances = 'reports/suppliers/balances';
  static const String supplierDebtors = 'reports/suppliers/balances/debtors';
  static const String supplierCreditors =
      'reports/suppliers/balances/creditors';
  static const String supplierOverCredit =
      'reports/suppliers/balances/over-credit';
  static const String supplierTrialBalance = 'reports/suppliers/trial-balance';
  static String supplierAccountMovement(String code) =>
      'reports/suppliers/$code/account-movement';
  static String supplierItemMovement(String code) =>
      'reports/suppliers/$code/item-movement';
  static String supplierItemMovementByItem(String code, String itemCode) =>
      'reports/suppliers/$code/items/$itemCode/movement';
  static const String supplierLifecycle = 'reports/suppliers/items/lifecycle';
  static const String salesTotals = 'reports/sales/totals';
  static const String salesNet = 'reports/sales/net';
  static const String salesReturnsNet = 'reports/sales/returns/net';
  static const String salesItemsMovement = 'reports/sales/items-movement';
  static const String salesSessions = 'reports/sales/sessions';
  static String salesSessionDetail(String num) => 'reports/sales/sessions/$num';
  static const String purchasesTotals = 'reports/purchases/totals';
  static const String purchasesNet = 'reports/purchases/net';
  static const String purchasesReturnsTotals =
      'reports/purchases/returns/totals';
  static const String purchasesReturnsNet = 'reports/purchases/returns/net';
  static const String purchasesItemsMovement =
      'reports/purchases/items-movement';
  static const String purchasesReturnsItemsMovement =
      'reports/purchases/returns/items-movement';
  static const String itemsPurchaseTotals = 'reports/items/purchase-totals';
  static const String itemsSalesTotals = 'reports/items/sales-totals';
  static const String itemsSalesTotalsByUnit =
      'reports/items/sales-totals/by-unit';
  static const String accountsTrialBalance = 'reports/accounts/trial-balance';
  static const String accountsJournalEntries =
      'reports/accounts/journal-entries';
  static const String accountsTax = 'reports/accounts/tax';
  static const String installmentsDue = 'reports/installments/due';
  static const String installmentsStatements =
      'reports/installments/statements';
  static const String installmentsOverdue = 'reports/installments/overdue';
  static const String installmentsExpectedRevenue =
      'reports/installments/expected-revenue';
  static const String installmentsActiveContracts =
      'reports/installments/active-contracts';
  static const String installmentsProfit = 'reports/installments/profit';
  static const String stockStores = 'reports/stock/stores';
  static const String stockInventoryCount = 'reports/stock/inventory/count';
  static const String stockInventoryCost = 'reports/stock/inventory/cost';
  static const String stockInventoryDatedCount =
      'reports/stock/inventory-dated/count';
  static const String stockInventoryDatedCost =
      'reports/stock/inventory-dated/cost';
  static const String stockMovementDetailedCount =
      'reports/stock/movement-detailed/count';
  static const String stockMovementDetailedCost =
      'reports/stock/movement-detailed/cost';
  static const String stockByStore = 'reports/stock/by-store';
  static const String installmentsGuarantors =
      'reports/installments/guarantors';

  static String installmentsGuarantorDetail(String guarantorCode) =>
      'reports/installments/guarantors/$guarantorCode';

  static String customerStatistics(String code) =>
      'reports/customers/$code/statistics';
}
