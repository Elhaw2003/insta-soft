import 'dart:convert';

import 'package:insta_soft_app/core/helper/cache/shared_prefs_caching.dart';
import 'package:insta_soft_app/core/helper/cache/shared_prefs_keys.dart';
import 'package:insta_soft_app/features/installments/data/models/due_installments_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_statements_response_model.dart';

class InstallmentsLocalDataSource {
  InstallmentsLocalDataSource(this._sharedPrefs);

  final SharedPrefsCaching _sharedPrefs;

  Future<void> cacheDueInstallments(DueInstallmentsResponseModel response) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.dueInstallments,
      value: jsonEncode(response.toJson()),
    );
  }

  DueInstallmentsResponseModel? getCachedDueInstallments() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.dueInstallments,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return DueInstallmentsResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> cacheInstallmentStatements(
    InstallmentStatementsResponseModel response,
  ) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.installmentStatements,
      value: jsonEncode(response.toJson()),
    );
  }

  InstallmentStatementsResponseModel? getCachedInstallmentStatements() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.installmentStatements,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return InstallmentStatementsResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> clearInstallmentsCache() async {
    await _sharedPrefs.remove(key: SharedPrefsKeys.dueInstallments);
    await _sharedPrefs.remove(key: SharedPrefsKeys.installmentStatements);
  }
}
