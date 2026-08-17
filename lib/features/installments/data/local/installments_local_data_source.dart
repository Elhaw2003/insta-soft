import 'dart:convert';

import 'package:insta_soft_app/core/helper/cache/shared_prefs_caching.dart';
import 'package:insta_soft_app/core/helper/cache/shared_prefs_keys.dart';
import 'package:insta_soft_app/features/installments/data/models/active_contracts_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/due_installments_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/expected_revenue_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/guarantors_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_profit_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_statements_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/overdue_installments_response_model.dart';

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

  Future<void> cacheOverdueInstallments(
    OverdueInstallmentsResponseModel response,
  ) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.overdueInstallments,
      value: jsonEncode(response.toJson()),
    );
  }

  OverdueInstallmentsResponseModel? getCachedOverdueInstallments() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.overdueInstallments,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return OverdueInstallmentsResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> cacheExpectedRevenue(ExpectedRevenueResponseModel response) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.expectedRevenue,
      value: jsonEncode(response.toJson()),
    );
  }

  ExpectedRevenueResponseModel? getCachedExpectedRevenue() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.expectedRevenue,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return ExpectedRevenueResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> cacheActiveContracts(ActiveContractsResponseModel response) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.activeContracts,
      value: jsonEncode(response.toJson()),
    );
  }

  ActiveContractsResponseModel? getCachedActiveContracts() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.activeContracts,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return ActiveContractsResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> cacheInstallmentProfit(
    InstallmentProfitResponseModel response,
  ) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.installmentProfit,
      value: jsonEncode(response.toJson()),
    );
  }

  InstallmentProfitResponseModel? getCachedInstallmentProfit() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.installmentProfit,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return InstallmentProfitResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> cacheGuarantors(GuarantorsResponseModel response) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.guarantors,
      value: jsonEncode(response.toJson()),
    );
  }

  GuarantorsResponseModel? getCachedGuarantors() {
    final jsonString = _sharedPrefs.getString(key: SharedPrefsKeys.guarantors);
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return GuarantorsResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> clearInstallmentsCache() async {
    await _sharedPrefs.remove(key: SharedPrefsKeys.dueInstallments);
    await _sharedPrefs.remove(key: SharedPrefsKeys.installmentStatements);
    await _sharedPrefs.remove(key: SharedPrefsKeys.overdueInstallments);
    await _sharedPrefs.remove(key: SharedPrefsKeys.expectedRevenue);
    await _sharedPrefs.remove(key: SharedPrefsKeys.activeContracts);
    await _sharedPrefs.remove(key: SharedPrefsKeys.installmentProfit);
    await _sharedPrefs.remove(key: SharedPrefsKeys.guarantors);
  }
}
