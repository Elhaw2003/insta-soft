import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/exceptions.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/core/errors/failure_mapper.dart';
import 'package:insta_soft_app/core/networking/api_consumer.dart';
import 'package:insta_soft_app/core/networking/end_points.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_account_movement_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_balances_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_earnings_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_item_movement_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_lifecycle_mode.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_lifecycle_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_stagnant_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_statistics_model.dart';
import 'package:insta_soft_app/features/customers/data/local/customer_balances_local_data_source.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_trial_balance_response_model.dart';
import 'package:insta_soft_app/features/customers/data/repo/customer_balances_repo.dart';

class CustomerBalancesRepoImplementation implements CustomerBalancesRepo {
  CustomerBalancesRepoImplementation({
    required this.apiConsumer,
    required this.localDataSource,
  });

  final ApiConsumer apiConsumer;
  final CustomerBalancesLocalDataSource localDataSource;

  @override
  Future<Either<Failure, CustomerBalancesResponseModel>> getCustomerBalances({
    String? query,
    int page = 1,
    int perPage = 25,
  }) async {
    final trimmedQuery = query?.trim();
    final shouldCache =
        page == 1 && (trimmedQuery == null || trimmedQuery.isEmpty);

    try {
      final response = await apiConsumer.get(
        EndPoints.customerBalances,
        queryParameters: {
          'page': page,
          'per_page': perPage,
          if (trimmedQuery != null && trimmedQuery.isNotEmpty)
            'q': trimmedQuery,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidCustomerBalancesResponse);
      }

      final model = CustomerBalancesResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheCustomerBalances(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedCustomerBalances();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedCustomerBalances();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  CustomerBalancesResponseModel? getCachedCustomerBalances() {
    return localDataSource.getCachedCustomerBalances();
  }

  @override
  Future<Either<Failure, CustomerBalancesResponseModel>> getCustomerDebtors({
    String? query,
    int page = 1,
    int perPage = 25,
  }) async {
    final trimmedQuery = query?.trim();
    final shouldCache =
        page == 1 && (trimmedQuery == null || trimmedQuery.isEmpty);

    try {
      final response = await apiConsumer.get(
        EndPoints.customerDebtors,
        queryParameters: {
          'page': page,
          'per_page': perPage,
          if (trimmedQuery != null && trimmedQuery.isNotEmpty)
            'q': trimmedQuery,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidCustomerBalancesResponse);
      }

      final model = CustomerBalancesResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheCustomerDebtors(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedCustomerDebtors();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedCustomerDebtors();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  CustomerBalancesResponseModel? getCachedCustomerDebtors() {
    return localDataSource.getCachedCustomerDebtors();
  }

  @override
  Future<Either<Failure, CustomerBalancesResponseModel>> getCustomerCreditors({
    String? query,
    int page = 1,
    int perPage = 25,
  }) async {
    final trimmedQuery = query?.trim();
    final shouldCache =
        page == 1 && (trimmedQuery == null || trimmedQuery.isEmpty);

    try {
      final response = await apiConsumer.get(
        EndPoints.customerCreditors,
        queryParameters: {
          'page': page,
          'per_page': perPage,
          if (trimmedQuery != null && trimmedQuery.isNotEmpty)
            'q': trimmedQuery,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidCustomerBalancesResponse);
      }

      final model = CustomerBalancesResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheCustomerCreditors(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedCustomerCreditors();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedCustomerCreditors();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  CustomerBalancesResponseModel? getCachedCustomerCreditors() {
    return localDataSource.getCachedCustomerCreditors();
  }

  @override
  Future<Either<Failure, CustomerBalancesResponseModel>> getCustomerOverCredit({
    String? query,
    int page = 1,
    int perPage = 25,
  }) async {
    final trimmedQuery = query?.trim();
    final shouldCache =
        page == 1 && (trimmedQuery == null || trimmedQuery.isEmpty);

    try {
      final response = await apiConsumer.get(
        EndPoints.customerOverCredit,
        queryParameters: {
          'page': page,
          'per_page': perPage,
          if (trimmedQuery != null && trimmedQuery.isNotEmpty)
            'q': trimmedQuery,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidCustomerBalancesResponse);
      }

      final model = CustomerBalancesResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheCustomerOverCredit(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedCustomerOverCredit();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedCustomerOverCredit();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  CustomerBalancesResponseModel? getCachedCustomerOverCredit() {
    return localDataSource.getCachedCustomerOverCredit();
  }

  @override
  Future<Either<Failure, CustomerEarningsResponseModel>> getCustomerEarnings({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    String sort = 'desc',
    int page = 1,
    int perPage = 25,
  }) async {
    final hasCustomDates =
        dateFrom != null &&
        dateFrom.isNotEmpty &&
        dateTo != null &&
        dateTo.isNotEmpty;
    final shouldCache =
        page == 1 &&
        !hasCustomDates &&
        period == 4 &&
        sort == 'desc';

    try {
      final response = await apiConsumer.get(
        EndPoints.customerEarnings,
        queryParameters: {
          if (hasCustomDates) ...{
            'date_from': dateFrom,
            'date_to': dateTo,
          } else
            'period': period,
          'sort': sort,
          'page': page,
          'per_page': perPage,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidCustomerEarningsResponse);
      }

      final model = CustomerEarningsResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheCustomerEarnings(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedCustomerEarnings();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedCustomerEarnings();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  CustomerEarningsResponseModel? getCachedCustomerEarnings() {
    return localDataSource.getCachedCustomerEarnings();
  }

  @override
  Future<Either<Failure, CustomerStagnantResponseModel>> getCustomerStagnant({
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
        EndPoints.customerStagnant,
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
        throw ServerException(AppStrings.invalidCustomerStagnantResponse);
      }

      final model = CustomerStagnantResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheCustomerStagnant(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedCustomerStagnant();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedCustomerStagnant();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  CustomerStagnantResponseModel? getCachedCustomerStagnant() {
    return localDataSource.getCachedCustomerStagnant();
  }

  @override
  Future<Either<Failure, CustomerTrialBalanceResponseModel>>
  getCustomerTrialBalance({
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
        EndPoints.customerTrialBalance,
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
        throw ServerException(AppStrings.invalidCustomerTrialBalanceResponse);
      }

      final model = CustomerTrialBalanceResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheCustomerTrialBalance(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedCustomerTrialBalance();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedCustomerTrialBalance();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  CustomerTrialBalanceResponseModel? getCachedCustomerTrialBalance() {
    return localDataSource.getCachedCustomerTrialBalance();
  }

  @override
  Future<Either<Failure, CustomerStatisticsModel>> getCustomerStatistics({
    required String code,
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
        EndPoints.customerStatistics(code),
        queryParameters: {
          if (hasCustomDates) ...{
            'date_from': dateFrom,
            'date_to': dateTo,
          } else
            'period': period,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidCustomerStatisticsResponse);
      }

      final responseMap = Map<String, dynamic>.from(response);
      final data = responseMap['data'];
      if (data is! Map) {
        throw ServerException(AppStrings.invalidCustomerStatisticsResponse);
      }

      final model = CustomerStatisticsModel.fromJson(
        Map<String, dynamic>.from(data),
      );

      if (shouldCache) {
        await localDataSource.cacheCustomerStatistics(
          code: code,
          response: model,
        );
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedCustomerStatistics(code);
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedCustomerStatistics(code);
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  CustomerStatisticsModel? getCachedCustomerStatistics(String code) {
    return localDataSource.getCachedCustomerStatistics(code);
  }

  @override
  Future<Either<Failure, CustomerAccountMovementResponseModel>>
  getCustomerAccountMovement({
    required String code,
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final hasCustomDates =
          dateFrom != null &&
          dateFrom.isNotEmpty &&
          dateTo != null &&
          dateTo.isNotEmpty;

      final response = await apiConsumer.get(
        EndPoints.customerAccountMovement(code),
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
        throw ServerException(AppStrings.invalidCustomerAccountMovementResponse);
      }

      return Right(
        CustomerAccountMovementResponseModel.fromJson(
          Map<String, dynamic>.from(response),
        ),
      );
    } on AppException catch (exception) {
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, CustomerItemMovementResponseModel>>
  getCustomerItemMovement({
    required String code,
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final hasCustomDates =
          dateFrom != null &&
          dateFrom.isNotEmpty &&
          dateTo != null &&
          dateTo.isNotEmpty;

      final response = await apiConsumer.get(
        EndPoints.customerItemMovement(code),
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
        throw ServerException(AppStrings.invalidCustomerItemMovementResponse);
      }

      return Right(
        CustomerItemMovementResponseModel.fromJson(
          Map<String, dynamic>.from(response),
        ),
      );
    } on AppException catch (exception) {
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, CustomerItemMovementResponseModel>>
  getCustomerItemMovementByItem({
    required String code,
    required String itemCode,
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final hasCustomDates =
          dateFrom != null &&
          dateFrom.isNotEmpty &&
          dateTo != null &&
          dateTo.isNotEmpty;

      final response = await apiConsumer.get(
        EndPoints.customerItemMovementByItem(code, itemCode),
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
        throw ServerException(AppStrings.invalidCustomerItemMovementResponse);
      }

      return Right(
        CustomerItemMovementResponseModel.fromJson(
          Map<String, dynamic>.from(response),
        ),
      );
    } on AppException catch (exception) {
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, CustomerLifecycleResponseModel>>
  getCustomerLifecycle({
    required String customerCode,
    required String itemCode,
    required CustomerLifecycleMode mode,
    int period = 4,
    String? dateFrom,
    String? dateTo,
    bool withStockBalance = false,
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final hasCustomDates =
          dateFrom != null &&
          dateFrom.isNotEmpty &&
          dateTo != null &&
          dateTo.isNotEmpty;

      final response = await apiConsumer.get(
        EndPoints.customerLifecycle,
        queryParameters: {
          'mode': mode.apiValue,
          'customer_code': customerCode,
          'item_code': itemCode,
          'with_stock_balance': withStockBalance,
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
        throw ServerException(AppStrings.invalidCustomerLifecycleResponse);
      }

      return Right(
        CustomerLifecycleResponseModel.fromJson(
          mode: mode,
          json: Map<String, dynamic>.from(response),
        ),
      );
    } on AppException catch (exception) {
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      return Left(UnexpectedFailure(error.toString()));
    }
  }
}
