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

  static String customerStatistics(String code) =>
      '$customerStatisticsPrefix$code';
}
