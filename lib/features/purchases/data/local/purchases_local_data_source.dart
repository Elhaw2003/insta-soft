import 'dart:convert';

import 'package:insta_soft_app/core/helper/cache/shared_prefs_caching.dart';
import 'package:insta_soft_app/core/helper/cache/shared_prefs_keys.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_invoices_response_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_item_totals_response_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_items_movement_response_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_net_response_model.dart';

class PurchasesLocalDataSource {
  PurchasesLocalDataSource(this._sharedPrefs);

  final SharedPrefsCaching _sharedPrefs;

  Future<void> cachePurchaseInvoices(PurchaseInvoicesResponseModel response) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.purchaseInvoices,
      value: jsonEncode(response.toJson()),
    );
  }

  PurchaseInvoicesResponseModel? getCachedPurchaseInvoices() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.purchaseInvoices,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return PurchaseInvoicesResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> cachePurchaseNet(PurchaseNetResponseModel response) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.purchaseNet,
      value: jsonEncode(response.toJson()),
    );
  }

  PurchaseNetResponseModel? getCachedPurchaseNet() {
    final jsonString = _sharedPrefs.getString(key: SharedPrefsKeys.purchaseNet);
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return PurchaseNetResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> cachePurchaseReturnInvoices(
    PurchaseInvoicesResponseModel response,
  ) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.purchaseReturnInvoices,
      value: jsonEncode(response.toJson()),
    );
  }

  PurchaseInvoicesResponseModel? getCachedPurchaseReturnInvoices() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.purchaseReturnInvoices,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return PurchaseInvoicesResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> cachePurchaseReturnsNet(PurchaseNetResponseModel response) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.purchaseReturnsNet,
      value: jsonEncode(response.toJson()),
    );
  }

  PurchaseNetResponseModel? getCachedPurchaseReturnsNet() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.purchaseReturnsNet,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return PurchaseNetResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> cachePurchaseItemsMovement(
    PurchaseItemsMovementResponseModel response,
  ) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.purchaseItemsMovement,
      value: jsonEncode(response.toJson()),
    );
  }

  PurchaseItemsMovementResponseModel? getCachedPurchaseItemsMovement() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.purchaseItemsMovement,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return PurchaseItemsMovementResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> cachePurchaseReturnItemsMovement(
    PurchaseItemsMovementResponseModel response,
  ) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.purchaseReturnItemsMovement,
      value: jsonEncode(response.toJson()),
    );
  }

  PurchaseItemsMovementResponseModel? getCachedPurchaseReturnItemsMovement() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.purchaseReturnItemsMovement,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return PurchaseItemsMovementResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> cachePurchaseItemTotals(
    PurchaseItemTotalsResponseModel response,
  ) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.purchaseItemTotals,
      value: jsonEncode(response.toJson()),
    );
  }

  PurchaseItemTotalsResponseModel? getCachedPurchaseItemTotals() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.purchaseItemTotals,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return PurchaseItemTotalsResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> clearPurchasesCache() async {
    await _sharedPrefs.remove(key: SharedPrefsKeys.purchaseInvoices);
    await _sharedPrefs.remove(key: SharedPrefsKeys.purchaseNet);
    await _sharedPrefs.remove(key: SharedPrefsKeys.purchaseReturnInvoices);
    await _sharedPrefs.remove(key: SharedPrefsKeys.purchaseReturnsNet);
    await _sharedPrefs.remove(key: SharedPrefsKeys.purchaseItemsMovement);
    await _sharedPrefs.remove(key: SharedPrefsKeys.purchaseReturnItemsMovement);
    await _sharedPrefs.remove(key: SharedPrefsKeys.purchaseItemTotals);
  }
}
