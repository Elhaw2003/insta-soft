import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/exceptions.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/core/errors/failure_mapper.dart';
import 'package:insta_soft_app/core/networking/api_consumer.dart';
import 'package:insta_soft_app/core/networking/end_points.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/purchases/data/local/purchases_local_data_source.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_invoices_response_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_item_totals_response_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_items_movement_response_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_net_response_model.dart';
import 'package:insta_soft_app/features/purchases/data/repo/purchases_repo.dart';

class PurchasesRepoImplementation implements PurchasesRepo {
  PurchasesRepoImplementation({
    required this.apiConsumer,
    required this.localDataSource,
  });

  final ApiConsumer apiConsumer;
  final PurchasesLocalDataSource localDataSource;

  @override
  Future<Either<Failure, PurchaseInvoicesResponseModel>> getPurchaseInvoices({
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
        EndPoints.purchasesTotals,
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
        throw ServerException(AppStrings.invalidPurchaseInvoicesResponse);
      }

      final model = PurchaseInvoicesResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cachePurchaseInvoices(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedPurchaseInvoices();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedPurchaseInvoices();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  PurchaseInvoicesResponseModel? getCachedPurchaseInvoices() {
    return localDataSource.getCachedPurchaseInvoices();
  }

  @override
  Future<Either<Failure, PurchaseNetResponseModel>> getPurchaseNet({
    String groupBy = 'day',
    bool includeReturns = false,
    int period = 4,
    String? dateFrom,
    String? dateTo,
  }) async {
    final hasCustomDates =
        dateFrom != null &&
        dateFrom.isNotEmpty &&
        dateTo != null &&
        dateTo.isNotEmpty;
    final shouldCache =
        !hasCustomDates &&
        period == 4 &&
        groupBy == 'day' &&
        !includeReturns;

    try {
      final response = await apiConsumer.get(
        EndPoints.purchasesNet,
        queryParameters: {
          'group_by': groupBy,
          'include_returns': includeReturns,
          if (hasCustomDates) ...{
            'date_from': dateFrom,
            'date_to': dateTo,
          } else
            'period': period,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidPurchaseNetResponse);
      }

      final model = PurchaseNetResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cachePurchaseNet(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedPurchaseNet();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedPurchaseNet();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  PurchaseNetResponseModel? getCachedPurchaseNet() {
    return localDataSource.getCachedPurchaseNet();
  }

  @override
  Future<Either<Failure, PurchaseInvoicesResponseModel>>
  getPurchaseReturnInvoices({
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
        EndPoints.purchasesReturnsTotals,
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
        throw ServerException(AppStrings.invalidPurchaseReturnInvoicesResponse);
      }

      final model = PurchaseInvoicesResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cachePurchaseReturnInvoices(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedPurchaseReturnInvoices();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedPurchaseReturnInvoices();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  PurchaseInvoicesResponseModel? getCachedPurchaseReturnInvoices() {
    return localDataSource.getCachedPurchaseReturnInvoices();
  }

  @override
  Future<Either<Failure, PurchaseNetResponseModel>> getPurchaseReturnsNet({
    String groupBy = 'day',
    int period = 4,
    String? dateFrom,
    String? dateTo,
  }) async {
    final hasCustomDates =
        dateFrom != null &&
        dateFrom.isNotEmpty &&
        dateTo != null &&
        dateTo.isNotEmpty;
    final shouldCache =
        !hasCustomDates && period == 4 && groupBy == 'day';

    try {
      final response = await apiConsumer.get(
        EndPoints.purchasesReturnsNet,
        queryParameters: {
          'group_by': groupBy,
          if (hasCustomDates) ...{
            'date_from': dateFrom,
            'date_to': dateTo,
          } else
            'period': period,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidPurchaseReturnsNetResponse);
      }

      final model = PurchaseNetResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cachePurchaseReturnsNet(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedPurchaseReturnsNet();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedPurchaseReturnsNet();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  PurchaseNetResponseModel? getCachedPurchaseReturnsNet() {
    return localDataSource.getCachedPurchaseReturnsNet();
  }

  @override
  Future<Either<Failure, PurchaseItemsMovementResponseModel>>
  getPurchaseItemsMovement({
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
        EndPoints.purchasesItemsMovement,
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
        throw ServerException(AppStrings.invalidPurchaseItemMovementResponse);
      }

      final model = PurchaseItemsMovementResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cachePurchaseItemsMovement(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedPurchaseItemsMovement();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedPurchaseItemsMovement();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  PurchaseItemsMovementResponseModel? getCachedPurchaseItemsMovement() {
    return localDataSource.getCachedPurchaseItemsMovement();
  }

  @override
  Future<Either<Failure, PurchaseItemsMovementResponseModel>>
  getPurchaseReturnItemsMovement({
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
        EndPoints.purchasesReturnsItemsMovement,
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
        throw ServerException(
          AppStrings.invalidPurchaseReturnItemMovementResponse,
        );
      }

      final model = PurchaseItemsMovementResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cachePurchaseReturnItemsMovement(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedPurchaseReturnItemsMovement();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedPurchaseReturnItemsMovement();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  PurchaseItemsMovementResponseModel? getCachedPurchaseReturnItemsMovement() {
    return localDataSource.getCachedPurchaseReturnItemsMovement();
  }

  @override
  Future<Either<Failure, PurchaseItemTotalsResponseModel>>
  getPurchaseItemTotals({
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
        EndPoints.itemsPurchaseTotals,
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
        throw ServerException(AppStrings.invalidPurchaseItemTotalsResponse);
      }

      final model = PurchaseItemTotalsResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cachePurchaseItemTotals(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedPurchaseItemTotals();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedPurchaseItemTotals();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  PurchaseItemTotalsResponseModel? getCachedPurchaseItemTotals() {
    return localDataSource.getCachedPurchaseItemTotals();
  }
}
