import 'dart:convert';

import 'package:insta_soft_app/core/helper/cache/shared_prefs_caching.dart';
import 'package:insta_soft_app/core/helper/cache/shared_prefs_keys.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_balances_response_model.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_trial_balance_response_model.dart';

class SupplierBalancesLocalDataSource {
  SupplierBalancesLocalDataSource(this._sharedPrefs);

  final SharedPrefsCaching _sharedPrefs;

  Future<void> cacheSupplierBalances(
    SupplierBalancesResponseModel response,
  ) {
    return _cache(SharedPrefsKeys.supplierBalances, response);
  }

  SupplierBalancesResponseModel? getCachedSupplierBalances() {
    return _read(SharedPrefsKeys.supplierBalances);
  }

  Future<void> cacheSupplierDebtors(
    SupplierBalancesResponseModel response,
  ) {
    return _cache(SharedPrefsKeys.supplierDebtors, response);
  }

  SupplierBalancesResponseModel? getCachedSupplierDebtors() {
    return _read(SharedPrefsKeys.supplierDebtors);
  }

  Future<void> cacheSupplierCreditors(
    SupplierBalancesResponseModel response,
  ) {
    return _cache(SharedPrefsKeys.supplierCreditors, response);
  }

  SupplierBalancesResponseModel? getCachedSupplierCreditors() {
    return _read(SharedPrefsKeys.supplierCreditors);
  }

  Future<void> cacheSupplierOverCredit(
    SupplierBalancesResponseModel response,
  ) {
    return _cache(SharedPrefsKeys.supplierOverCredit, response);
  }

  SupplierBalancesResponseModel? getCachedSupplierOverCredit() {
    return _read(SharedPrefsKeys.supplierOverCredit);
  }

  Future<void> cacheSupplierTrialBalance(
    SupplierTrialBalanceResponseModel response,
  ) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.supplierTrialBalance,
      value: jsonEncode(response.toJson()),
    );
  }

  SupplierTrialBalanceResponseModel? getCachedSupplierTrialBalance() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.supplierTrialBalance,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return SupplierTrialBalanceResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> clearSupplierBalancesCache() async {
    await _sharedPrefs.remove(key: SharedPrefsKeys.supplierBalances);
    await _sharedPrefs.remove(key: SharedPrefsKeys.supplierDebtors);
    await _sharedPrefs.remove(key: SharedPrefsKeys.supplierCreditors);
    await _sharedPrefs.remove(key: SharedPrefsKeys.supplierOverCredit);
    await _sharedPrefs.remove(key: SharedPrefsKeys.supplierTrialBalance);
  }

  Future<void> _cache(
    String key,
    SupplierBalancesResponseModel response,
  ) {
    return _sharedPrefs.setString(
      key: key,
      value: jsonEncode(response.toJson()),
    );
  }

  SupplierBalancesResponseModel? _read(String key) {
    final jsonString = _sharedPrefs.getString(key: key);
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return SupplierBalancesResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }
}
