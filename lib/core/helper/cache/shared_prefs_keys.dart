class SharedPrefsKeys {
  SharedPrefsKeys._();

  static const String customerBalances = 'customer_balances_cache';
  static const String customerDebtors = 'customer_debtors_cache';
  static const String customerCreditors = 'customer_creditors_cache';
  static const String customerOverCredit = 'customer_over_credit_cache';
  static const String customerEarnings = 'customer_earnings_cache';
  static const String customerStagnant = 'customer_stagnant_cache';
  static const String customerTrialBalance = 'customer_trial_balance_cache';
  static const String customerStatisticsPrefix = 'customer_statistics_cache_';
  static const String supplierBalances = 'supplier_balances_cache';
  static const String supplierDebtors = 'supplier_debtors_cache';
  static const String supplierCreditors = 'supplier_creditors_cache';
  static const String supplierOverCredit = 'supplier_over_credit_cache';
  static const String supplierTrialBalance = 'supplier_trial_balance_cache';
  static const String salesInvoices = 'sales_invoices_cache';
  static const String salesNet = 'sales_net_cache';
  static const String salesReturns = 'sales_returns_cache';
  static const String salesItemsMovement = 'sales_items_movement_cache';
  static const String salesSessions = 'sales_sessions_cache';
  static const String purchaseInvoices = 'purchase_invoices_cache';
  static const String purchaseNet = 'purchase_net_cache';
  static const String purchaseReturnInvoices = 'purchase_return_invoices_cache';
  static const String purchaseReturnsNet = 'purchase_returns_net_cache';
  static const String purchaseItemsMovement = 'purchase_items_movement_cache';
  static const String purchaseReturnItemsMovement =
      'purchase_return_items_movement_cache';
  static const String purchaseItemTotals = 'purchase_item_totals_cache';
  static const String accountTrialBalance = 'account_trial_balance_cache';
  static const String journalEntries = 'journal_entries_cache';
  static const String taxReport = 'tax_report_cache';
  static const String dueInstallments = 'due_installments_cache';
  static const String installmentStatements = 'installment_statements_cache';
  static const String overdueInstallments = 'overdue_installments_cache';
  static const String expectedRevenue = 'expected_revenue_cache';
  static const String activeContracts = 'active_contracts_cache';
  static const String installmentProfit = 'installment_profit_cache';
  static const String guarantors = 'guarantors_cache';

  static String customerStatistics(String code) =>
      '$customerStatisticsPrefix$code';
}
