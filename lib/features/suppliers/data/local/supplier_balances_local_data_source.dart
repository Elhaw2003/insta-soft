import 'dart:convert';

import 'package:insta_soft_app/core/helper/cache/shared_prefs_caching.dart';
import 'package:insta_soft_app/core/helper/cache/shared_prefs_keys.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_balances_response_model.dart';

class SupplierBalancesLocalDataSource {
  SupplierBalancesLocalDataSource(this._sharedPrefs);

  final SharedPrefsCaching _sharedPrefs;

  Future<void> cacheSupplierBalances(
    SupplierBalancesResponseModel response,
  ) async {
    final jsonString = jsonEncode(response.toJson());
    await _sharedPrefs.setString(
      key: SharedPrefsKeys.supplierBalances,
      value: jsonString,
    );
  }

  SupplierBalancesResponseModel? getCachedSupplierBalances() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.supplierBalances,
    );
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

  Future<void> clearSupplierBalancesCache() async {
    await _sharedPrefs.remove(key: SharedPrefsKeys.supplierBalances);
  }
}
