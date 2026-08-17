import 'dart:convert';

import 'package:insta_soft_app/core/helper/cache/shared_prefs_caching.dart';
import 'package:insta_soft_app/core/helper/cache/shared_prefs_keys.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_invoices_response_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_items_movement_response_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_net_response_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_sessions_response_model.dart';

class SalesLocalDataSource {
  SalesLocalDataSource(this._sharedPrefs);

  final SharedPrefsCaching _sharedPrefs;

  Future<void> cacheSalesInvoices(SalesInvoicesResponseModel response) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.salesInvoices,
      value: jsonEncode(response.toJson()),
    );
  }

  SalesInvoicesResponseModel? getCachedSalesInvoices() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.salesInvoices,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return SalesInvoicesResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> cacheSalesNet(SalesNetResponseModel response) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.salesNet,
      value: jsonEncode(response.toJson()),
    );
  }

  SalesNetResponseModel? getCachedSalesNet() {
    final jsonString = _sharedPrefs.getString(key: SharedPrefsKeys.salesNet);
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return SalesNetResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> cacheSalesReturns(SalesNetResponseModel response) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.salesReturns,
      value: jsonEncode(response.toJson()),
    );
  }

  SalesNetResponseModel? getCachedSalesReturns() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.salesReturns,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return SalesNetResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> cacheSalesItemsMovement(
    SalesItemsMovementResponseModel response,
  ) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.salesItemsMovement,
      value: jsonEncode(response.toJson()),
    );
  }

  SalesItemsMovementResponseModel? getCachedSalesItemsMovement() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.salesItemsMovement,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return SalesItemsMovementResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> cacheSalesSessions(SalesSessionsResponseModel response) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.salesSessions,
      value: jsonEncode(response.toJson()),
    );
  }

  SalesSessionsResponseModel? getCachedSalesSessions() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.salesSessions,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return SalesSessionsResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> clearSalesCache() async {
    await _sharedPrefs.remove(key: SharedPrefsKeys.salesInvoices);
    await _sharedPrefs.remove(key: SharedPrefsKeys.salesNet);
    await _sharedPrefs.remove(key: SharedPrefsKeys.salesReturns);
    await _sharedPrefs.remove(key: SharedPrefsKeys.salesItemsMovement);
    await _sharedPrefs.remove(key: SharedPrefsKeys.salesSessions);
  }
}
