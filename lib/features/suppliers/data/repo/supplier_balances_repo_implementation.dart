import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/exceptions.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/core/errors/failure_mapper.dart';
import 'package:insta_soft_app/core/networking/api_consumer.dart';
import 'package:insta_soft_app/core/networking/end_points.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_account_movement_response_model.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_balances_response_model.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_item_movement_response_model.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_lifecycle_mode.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_lifecycle_response_model.dart';
import 'package:insta_soft_app/features/suppliers/data/local/supplier_balances_local_data_source.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_trial_balance_response_model.dart';
import 'package:insta_soft_app/features/suppliers/data/repo/supplier_balances_repo.dart';

class SupplierBalancesRepoImplementation implements SupplierBalancesRepo {
  SupplierBalancesRepoImplementation({
    required this.apiConsumer,
    required this.localDataSource,
  });

  final ApiConsumer apiConsumer;
  final SupplierBalancesLocalDataSource localDataSource;

  @override
  Future<Either<Failure, SupplierBalancesResponseModel>> getSupplierBalances({
    String? query,
    int page = 1,
    int perPage = 25,
  }) async {
    final trimmedQuery = query?.trim();
    final shouldCache =
        page == 1 && (trimmedQuery == null || trimmedQuery.isEmpty);

    try {
      final response = await apiConsumer.get(
        EndPoints.supplierBalances,
        queryParameters: {
          'page': page,
          'per_page': perPage,
          if (trimmedQuery != null && trimmedQuery.isNotEmpty)
            'q': trimmedQuery,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidSupplierBalancesResponse);
      }

      final model = SupplierBalancesResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheSupplierBalances(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedSupplierBalances();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedSupplierBalances();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  SupplierBalancesResponseModel? getCachedSupplierBalances() {
    return localDataSource.getCachedSupplierBalances();
  }

  @override
  Future<Either<Failure, SupplierBalancesResponseModel>> getSupplierDebtors({
    String? query,
    int page = 1,
    int perPage = 25,
  }) async {
    final trimmedQuery = query?.trim();
    final shouldCache =
        page == 1 && (trimmedQuery == null || trimmedQuery.isEmpty);

    try {
      final response = await apiConsumer.get(
        EndPoints.supplierDebtors,
        queryParameters: {
          'page': page,
          'per_page': perPage,
          if (trimmedQuery != null && trimmedQuery.isNotEmpty)
            'q': trimmedQuery,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidSupplierBalancesResponse);
      }

      final model = SupplierBalancesResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheSupplierDebtors(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedSupplierDebtors();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedSupplierDebtors();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  SupplierBalancesResponseModel? getCachedSupplierDebtors() {
    return localDataSource.getCachedSupplierDebtors();
  }

  @override
  Future<Either<Failure, SupplierBalancesResponseModel>> getSupplierCreditors({
    String? query,
    int page = 1,
    int perPage = 25,
  }) async {
    final trimmedQuery = query?.trim();
    final shouldCache =
        page == 1 && (trimmedQuery == null || trimmedQuery.isEmpty);

    try {
      final response = await apiConsumer.get(
        EndPoints.supplierCreditors,
        queryParameters: {
          'page': page,
          'per_page': perPage,
          if (trimmedQuery != null && trimmedQuery.isNotEmpty)
            'q': trimmedQuery,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidSupplierBalancesResponse);
      }

      final model = SupplierBalancesResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheSupplierCreditors(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedSupplierCreditors();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedSupplierCreditors();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  SupplierBalancesResponseModel? getCachedSupplierCreditors() {
    return localDataSource.getCachedSupplierCreditors();
  }

  @override
  Future<Either<Failure, SupplierBalancesResponseModel>> getSupplierOverCredit({
    String? query,
    int page = 1,
    int perPage = 25,
  }) async {
    final trimmedQuery = query?.trim();
    final shouldCache =
        page == 1 && (trimmedQuery == null || trimmedQuery.isEmpty);

    try {
      final response = await apiConsumer.get(
        EndPoints.supplierOverCredit,
        queryParameters: {
          'page': page,
          'per_page': perPage,
          if (trimmedQuery != null && trimmedQuery.isNotEmpty)
            'q': trimmedQuery,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidSupplierBalancesResponse);
      }

      final model = SupplierBalancesResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheSupplierOverCredit(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedSupplierOverCredit();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedSupplierOverCredit();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  SupplierBalancesResponseModel? getCachedSupplierOverCredit() {
    return localDataSource.getCachedSupplierOverCredit();
  }

  @override
  Future<Either<Failure, SupplierTrialBalanceResponseModel>>
  getSupplierTrialBalance({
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
        EndPoints.supplierTrialBalance,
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
        throw ServerException(AppStrings.invalidSupplierTrialBalanceResponse);
      }

      final model = SupplierTrialBalanceResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheSupplierTrialBalance(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedSupplierTrialBalance();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedSupplierTrialBalance();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  SupplierTrialBalanceResponseModel? getCachedSupplierTrialBalance() {
    return localDataSource.getCachedSupplierTrialBalance();
  }

  @override
  Future<Either<Failure, SupplierAccountMovementResponseModel>>
  getSupplierAccountMovement({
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
        EndPoints.supplierAccountMovement(code),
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
        throw ServerException(AppStrings.invalidSupplierAccountMovementResponse);
      }

      return Right(
        SupplierAccountMovementResponseModel.fromJson(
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
  Future<Either<Failure, SupplierItemMovementResponseModel>>
  getSupplierItemMovement({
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
        EndPoints.supplierItemMovement(code),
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
        throw ServerException(AppStrings.invalidSupplierItemMovementResponse);
      }

      return Right(
        SupplierItemMovementResponseModel.fromJson(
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
  Future<Either<Failure, SupplierItemMovementResponseModel>>
  getSupplierItemMovementByItem({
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
        EndPoints.supplierItemMovementByItem(code, itemCode),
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
        throw ServerException(AppStrings.invalidSupplierItemMovementResponse);
      }

      return Right(
        SupplierItemMovementResponseModel.fromJson(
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
  Future<Either<Failure, SupplierLifecycleResponseModel>>
  getSupplierLifecycle({
    required String supplierCode,
    required String itemCode,
    required SupplierLifecycleMode mode,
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
        EndPoints.supplierLifecycle,
        queryParameters: {
          'mode': mode.apiValue,
          'supplier_code': supplierCode,
          'item_code': itemCode,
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
        throw ServerException(AppStrings.invalidSupplierLifecycleResponse);
      }

      return Right(
        SupplierLifecycleResponseModel.fromJson(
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
