import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/exceptions.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/core/errors/failure_mapper.dart';
import 'package:insta_soft_app/core/networking/api_consumer.dart';
import 'package:insta_soft_app/core/networking/end_points.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/accounts/data/local/accounts_local_data_source.dart';
import 'package:insta_soft_app/features/accounts/data/models/account_trial_balance_response_model.dart';
import 'package:insta_soft_app/features/accounts/data/models/journal_entries_response_model.dart';
import 'package:insta_soft_app/features/accounts/data/models/tax_report_model.dart';
import 'package:insta_soft_app/features/accounts/data/repo/accounts_repo.dart';

class AccountsRepoImplementation implements AccountsRepo {
  AccountsRepoImplementation({
    required this.apiConsumer,
    required this.localDataSource,
  });

  final ApiConsumer apiConsumer;
  final AccountsLocalDataSource localDataSource;

  @override
  Future<Either<Failure, AccountTrialBalanceResponseModel>>
  getAccountTrialBalance({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  }) async {
    final hasCustomDates =
        dateFrom != null &&
        dateFrom.isNotEmpty &&
        dateTo != null &&
        dateTo.isNotEmpty;
    final shouldCache = page == 1 && !hasCustomDates && period == 4;

    try {
      final response = await apiConsumer.get(
        EndPoints.accountsTrialBalance,
        queryParameters: {
          if (hasCustomDates) ...{
            'date_from': dateFrom,
            'date_to': dateTo,
          } else
            'period': period,
          'page': page,
          'per_page': perPage,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidAccountTrialBalanceResponse);
      }

      final model = AccountTrialBalanceResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheAccountTrialBalance(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedAccountTrialBalance();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedAccountTrialBalance();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  AccountTrialBalanceResponseModel? getCachedAccountTrialBalance() {
    return localDataSource.getCachedAccountTrialBalance();
  }

  @override
  Future<Either<Failure, JournalEntriesResponseModel>> getJournalEntries({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  }) async {
    final hasCustomDates =
        dateFrom != null &&
        dateFrom.isNotEmpty &&
        dateTo != null &&
        dateTo.isNotEmpty;
    final shouldCache = page == 1 && !hasCustomDates && period == 4;

    try {
      final response = await apiConsumer.get(
        EndPoints.accountsJournalEntries,
        queryParameters: {
          if (hasCustomDates) ...{
            'date_from': dateFrom,
            'date_to': dateTo,
          } else
            'period': period,
          'page': page,
          'per_page': perPage,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidJournalEntriesResponse);
      }

      final model = JournalEntriesResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheJournalEntries(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedJournalEntries();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedJournalEntries();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  JournalEntriesResponseModel? getCachedJournalEntries() {
    return localDataSource.getCachedJournalEntries();
  }

  @override
  Future<Either<Failure, TaxReportResponseModel>> getTaxReport({
    int period = 4,
    String? dateFrom,
    String? dateTo,
  }) async {
    final hasCustomDates =
        dateFrom != null &&
        dateFrom.isNotEmpty &&
        dateTo != null &&
        dateTo.isNotEmpty;
    final shouldCache = !hasCustomDates && period == 4;

    try {
      final response = await apiConsumer.get(
        EndPoints.accountsTax,
        queryParameters: {
          if (hasCustomDates) ...{
            'date_from': dateFrom,
            'date_to': dateTo,
          } else
            'period': period,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidTaxReportResponse);
      }

      final model = TaxReportResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheTaxReport(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedTaxReport();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedTaxReport();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  TaxReportResponseModel? getCachedTaxReport() {
    return localDataSource.getCachedTaxReport();
  }
}
