import 'dart:convert';

import 'package:insta_soft_app/core/helper/cache/shared_prefs_caching.dart';
import 'package:insta_soft_app/core/helper/cache/shared_prefs_keys.dart';
import 'package:insta_soft_app/features/accounts/data/models/account_trial_balance_response_model.dart';
import 'package:insta_soft_app/features/accounts/data/models/journal_entries_response_model.dart';
import 'package:insta_soft_app/features/accounts/data/models/tax_report_model.dart';

class AccountsLocalDataSource {
  AccountsLocalDataSource(this._sharedPrefs);

  final SharedPrefsCaching _sharedPrefs;

  Future<void> cacheAccountTrialBalance(
    AccountTrialBalanceResponseModel response,
  ) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.accountTrialBalance,
      value: jsonEncode(response.toJson()),
    );
  }

  AccountTrialBalanceResponseModel? getCachedAccountTrialBalance() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.accountTrialBalance,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return AccountTrialBalanceResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> cacheJournalEntries(JournalEntriesResponseModel response) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.journalEntries,
      value: jsonEncode(response.toJson()),
    );
  }

  JournalEntriesResponseModel? getCachedJournalEntries() {
    final jsonString = _sharedPrefs.getString(
      key: SharedPrefsKeys.journalEntries,
    );
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return JournalEntriesResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> cacheTaxReport(TaxReportResponseModel response) {
    return _sharedPrefs.setString(
      key: SharedPrefsKeys.taxReport,
      value: jsonEncode(response.toJson()),
    );
  }

  TaxReportResponseModel? getCachedTaxReport() {
    final jsonString = _sharedPrefs.getString(key: SharedPrefsKeys.taxReport);
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map) return null;
      return TaxReportResponseModel.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> clearAccountsCache() async {
    await _sharedPrefs.remove(key: SharedPrefsKeys.accountTrialBalance);
    await _sharedPrefs.remove(key: SharedPrefsKeys.journalEntries);
    await _sharedPrefs.remove(key: SharedPrefsKeys.taxReport);
  }
}
