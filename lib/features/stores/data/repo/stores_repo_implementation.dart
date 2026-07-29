import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/exceptions.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/core/errors/failure_mapper.dart';
import 'package:insta_soft_app/core/networking/api_consumer.dart';
import 'package:insta_soft_app/core/networking/end_points.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/stores/data/models/inventory_cost_response_model.dart';
import 'package:insta_soft_app/features/stores/data/models/inventory_count_response_model.dart';
import 'package:insta_soft_app/features/stores/data/models/item_purchase_totals_response_model.dart';
import 'package:insta_soft_app/features/stores/data/models/item_sales_totals_response_model.dart';
import 'package:insta_soft_app/features/stores/data/models/store_balance_response_model.dart';
import 'package:insta_soft_app/features/stores/data/models/store_movement_cost_response_model.dart';
import 'package:insta_soft_app/features/stores/data/models/store_movement_response_model.dart';
import 'package:insta_soft_app/features/stores/data/models/stock_stores_response_model.dart';
import 'package:insta_soft_app/features/stores/data/repo/stores_repo.dart';

class StoresRepoImplementation implements StoresRepo {
  StoresRepoImplementation({required this.apiConsumer});

  final ApiConsumer apiConsumer;

  @override
  Future<Either<Failure, StockStoresResponseModel>> getStockStores() async {
    try {
      final response = await apiConsumer.get(EndPoints.stockStores);

      if (response is! Map) {
        throw ServerException(AppStrings.invalidStockStoresResponse);
      }

      return Right(
        StockStoresResponseModel.fromJson(Map<String, dynamic>.from(response)),
      );
    } on AppException catch (exception) {
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, InventoryCountResponseModel>> getInventoryCount({
    required String storeCode,
    required String unit,
    required bool includeZero,
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final response = await apiConsumer.get(
        EndPoints.stockInventoryCount,
        queryParameters: {
          'store_code': storeCode,
          'unit': unit,
          'include_zero': includeZero,
          'page': page,
          'per_page': perPage,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidInventoryCountResponse);
      }

      return Right(
        InventoryCountResponseModel.fromJson(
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
  Future<Either<Failure, InventoryCostResponseModel>> getInventoryCost({
    required String storeCode,
    required String unit,
    required bool includeZero,
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final response = await apiConsumer.get(
        EndPoints.stockInventoryCost,
        queryParameters: {
          'store_code': storeCode,
          'unit': unit,
          'include_zero': includeZero,
          'page': page,
          'per_page': perPage,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidInventoryCountResponse);
      }

      return Right(
        InventoryCostResponseModel.fromJson(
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
  Future<Either<Failure, InventoryCountResponseModel>> getInventoryDatedCount({
    required String storeCode,
    required String unit,
    required bool includeZero,
    int? period,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final params = <String, dynamic>{
        'store_code': storeCode,
        'unit': unit,
        'include_zero': includeZero,
        'page': page,
        'per_page': perPage,
      };
      if (dateFrom != null && dateTo != null) {
        params['date_from'] = dateFrom;
        params['date_to'] = dateTo;
      } else if (period != null) {
        params['period'] = period;
      }

      final response = await apiConsumer.get(
        EndPoints.stockInventoryDatedCount,
        queryParameters: params,
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidInventoryCountResponse);
      }

      return Right(
        InventoryCountResponseModel.fromJson(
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
  Future<Either<Failure, InventoryCostResponseModel>> getInventoryDatedCost({
    required String storeCode,
    required String unit,
    required bool includeZero,
    int? period,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final params = <String, dynamic>{
        'store_code': storeCode,
        'unit': unit,
        'include_zero': includeZero,
        'page': page,
        'per_page': perPage,
      };
      if (dateFrom != null && dateTo != null) {
        params['date_from'] = dateFrom;
        params['date_to'] = dateTo;
      } else if (period != null) {
        params['period'] = period;
      }

      final response = await apiConsumer.get(
        EndPoints.stockInventoryDatedCost,
        queryParameters: params,
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidInventoryCostResponse);
      }

      return Right(
        InventoryCostResponseModel.fromJson(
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
  Future<Either<Failure, StoreMovementResponseModel>> getStoreMovementCount({
    required String storeCode,
    required String unit,
    required bool includeZero,
    int? period,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final params = <String, dynamic>{
        'store_code': storeCode,
        'unit': unit,
        'include_zero': includeZero,
        'page': page,
        'per_page': perPage,
      };
      if (dateFrom != null && dateTo != null) {
        params['date_from'] = dateFrom;
        params['date_to'] = dateTo;
      } else if (period != null) {
        params['period'] = period;
      }

      final response = await apiConsumer.get(
        EndPoints.stockMovementDetailedCount,
        queryParameters: params,
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidStoreMovementResponse);
      }

      return Right(
        StoreMovementResponseModel.fromJson(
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
  Future<Either<Failure, StoreMovementCostResponseModel>> getStoreMovementCost({
    required String storeCode,
    required String unit,
    required bool includeZero,
    int? period,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final params = <String, dynamic>{
        'store_code': storeCode,
        'unit': unit,
        'include_zero': includeZero,
        'page': page,
        'per_page': perPage,
      };
      if (dateFrom != null && dateTo != null) {
        params['date_from'] = dateFrom;
        params['date_to'] = dateTo;
      } else if (period != null) {
        params['period'] = period;
      }

      final response = await apiConsumer.get(
        EndPoints.stockMovementDetailedCost,
        queryParameters: params,
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidStoreMovementCostResponse);
      }

      return Right(
        StoreMovementCostResponseModel.fromJson(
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
  Future<Either<Failure, StoreBalanceResponseModel>> getStoreBalances({
    required String storeCode,
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final response = await apiConsumer.get(
        EndPoints.stockByStore,
        queryParameters: {
          'store_code': storeCode,
          'page': page,
          'per_page': perPage,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidStoreBalancesResponse);
      }

      return Right(
        StoreBalanceResponseModel.fromJson(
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
  Future<Either<Failure, ItemSalesTotalsResponseModel>> getItemSalesTotals({
    int? period,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  }) {
    return _getItemSalesTotalsReport(
      endpoint: EndPoints.itemsSalesTotals,
      invalidResponseMessage: AppStrings.invalidItemSalesTotalsResponse,
      period: period,
      dateFrom: dateFrom,
      dateTo: dateTo,
      page: page,
      perPage: perPage,
    );
  }

  @override
  Future<Either<Failure, ItemSalesTotalsResponseModel>>
  getItemSalesTotalsByUnit({
    int? period,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  }) {
    return _getItemSalesTotalsReport(
      endpoint: EndPoints.itemsSalesTotalsByUnit,
      invalidResponseMessage: AppStrings.invalidItemSalesTotalsByUnitResponse,
      period: period,
      dateFrom: dateFrom,
      dateTo: dateTo,
      page: page,
      perPage: perPage,
    );
  }

  @override
  Future<Either<Failure, ItemPurchaseTotalsResponseModel>>
  getItemPurchaseTotals({
    int? period,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final params = <String, dynamic>{
        'page': page,
        'per_page': perPage,
      };
      if (dateFrom != null && dateTo != null) {
        params['date_from'] = dateFrom;
        params['date_to'] = dateTo;
      } else if (period != null) {
        params['period'] = period;
      }

      final response = await apiConsumer.get(
        EndPoints.itemsPurchaseTotals,
        queryParameters: params,
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidItemPurchaseTotalsResponse);
      }

      return Right(
        ItemPurchaseTotalsResponseModel.fromJson(
          Map<String, dynamic>.from(response),
        ),
      );
    } on AppException catch (exception) {
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  Future<Either<Failure, ItemSalesTotalsResponseModel>>
  _getItemSalesTotalsReport({
    required String endpoint,
    required String invalidResponseMessage,
    int? period,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final params = <String, dynamic>{
        'page': page,
        'per_page': perPage,
      };
      if (dateFrom != null && dateTo != null) {
        params['date_from'] = dateFrom;
        params['date_to'] = dateTo;
      } else if (period != null) {
        params['period'] = period;
      }

      final response = await apiConsumer.get(
        endpoint,
        queryParameters: params,
      );

      if (response is! Map) {
        throw ServerException(invalidResponseMessage);
      }

      return Right(
        ItemSalesTotalsResponseModel.fromJson(
          Map<String, dynamic>.from(response),
        ),
      );
    } on AppException catch (exception) {
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      return Left(UnexpectedFailure(error.toString()));
    }
  }
}
