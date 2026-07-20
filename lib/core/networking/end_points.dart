class EndPoints {
  EndPoints._();

  static String get baseUrl => "http://192.168.1.40:8000//api/";

  static const String login = 'login';
  static const String reportsCatalog = 'reports/catalog';
  static const String customerBalances = 'reports/customers/balances';

  static String customerStatistics(String code) =>
      'reports/customers/$code/statistics';
}
