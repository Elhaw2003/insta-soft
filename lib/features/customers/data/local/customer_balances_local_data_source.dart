import 'dart:convert';

import 'package:insta_soft_app/core/helper/cache/shared_prefs_caching.dart';
import 'package:insta_soft_app/core/helper/cache/shared_prefs_keys.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_balances_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_earnings_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_stagnant_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_statistics_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_trial_balance_response_model.dart';

class CustomerBalancesLocalDataSource {
  CustomerBalancesLocalDataSource(this._sharedPrefs);

  final SharedPrefsCaching _sharedPrefs;

  Future<void> cacheCustomerBalances(
    CustomerBalancesResponseModel response,
  ) {
    return _cacheBalances(SharedPrefsKeys.customerBalances, response);
  }

  CustomerBalancesResponseModel? getCachedCustomerBalances() {
    return _readBalances(SharedPrefsKeys.customerBalances);
  }

  Future<void> cacheCustomerDebtors(
    CustomerBalancesResponseModel response,
  ) {
    return _cacheBalances(SharedPrefsKeys.customerDebtors, response);
  }

  CustomerBalancesResponseModel? getCachedCustomerDebtors() {
    return _readBalances(SharedPrefsKeys.customerDebtors);
  }

  Future<void> cacheCustomerCreditors(
    CustomerBalancesResponseModel response,
  ) {
    return _cacheBalances(SharedPrefsKeys.customerCreditors, response);
  }

  CustomerBalancesResponseModel? getCachedCustomerCreditors() {
    return _readBalances(SharedPrefsKeys.customerCreditors);
  }

  Future<void> cacheCustomerOverCredit(
    CustomerBalancesResponseModel response,
  ) {
    return _cacheBalances(SharedPrefsKeys.customerOverCredit, response);
  }

  CustomerBalancesResponseModel? getCachedCustomerOverCredit() {
    return _readBalances(SharedPrefsKeys.customerOverCredit);
  }

  Future<void> cacheCustomerEarnings(
    CustomerEarningsResponseModel response,
  ) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.customerEarnings,
      value: jsonEncode(response.toJson()),
    );
  }

  CustomerEarningsResponseModel? getCachedCustomerEarnings() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.customerEarnings,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return CustomerEarningsResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> cacheCustomerStagnant(
    CustomerStagnantResponseModel response,
  ) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.customerStagnant,
      value: jsonEncode(response.toJson()),
    );
  }

  CustomerStagnantResponseModel? getCachedCustomerStagnant() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.customerStagnant,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return CustomerStagnantResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> cacheCustomerTrialBalance(
    CustomerTrialBalanceResponseModel response,
  ) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.customerTrialBalance,
      value: jsonEncode(response.toJson()),
    );
  }

  CustomerTrialBalanceResponseModel? getCachedCustomerTrialBalance() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.customerTrialBalance,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return CustomerTrialBalanceResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> cacheCustomerStatistics({
    required String code,
    required CustomerStatisticsModel response,
  }) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.customerStatistics(code),
      value: jsonEncode(response.toJson()),
    );
  }

  CustomerStatisticsModel? getCachedCustomerStatistics(String code) {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.customerStatistics(code),
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return CustomerStatisticsModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> clearCustomerBalancesCache() async {
    await _sharedPrefs.remove(key: SharedPrefsKeys.customerBalances);
    await _sharedPrefs.remove(key: SharedPrefsKeys.customerDebtors);
    await _sharedPrefs.remove(key: SharedPrefsKeys.customerCreditors);
    await _sharedPrefs.remove(key: SharedPrefsKeys.customerOverCredit);
    await _sharedPrefs.remove(key: SharedPrefsKeys.customerEarnings);
    await _sharedPrefs.remove(key: SharedPrefsKeys.customerStagnant);
    await _sharedPrefs.remove(key: SharedPrefsKeys.customerTrialBalance);
    await _sharedPrefs.removeByPrefix(SharedPrefsKeys.customerStatisticsPrefix);
  }

  Future<void> _cacheBalances(
    String key,
    CustomerBalancesResponseModel response,
  ) {
    return _sharedPrefs.setString(
      key: key,
      value: jsonEncode(response.toJson()),
    );
  }

  CustomerBalancesResponseModel? _readBalances(String key) {
    final jsonString = _sharedPrefs.getString(key: key);
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return CustomerBalancesResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }
}
