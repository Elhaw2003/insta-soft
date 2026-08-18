import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/features/accounts/data/models/account_trial_balance_response_model.dart';
import 'package:insta_soft_app/features/accounts/data/models/journal_entries_response_model.dart';
import 'package:insta_soft_app/features/accounts/data/models/tax_report_model.dart';

abstract class AccountsRepo {
  Future<Either<Failure, AccountTrialBalanceResponseModel>>
  getAccountTrialBalance({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  AccountTrialBalanceResponseModel? getCachedAccountTrialBalance();

  Future<Either<Failure, JournalEntriesResponseModel>> getJournalEntries({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  JournalEntriesResponseModel? getCachedJournalEntries();

  Future<Either<Failure, TaxReportResponseModel>> getTaxReport({
    int period = 4,
    String? dateFrom,
    String? dateTo,
  });

  TaxReportResponseModel? getCachedTaxReport();
}
