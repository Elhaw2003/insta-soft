import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/features/stores/data/models/inventory_cost_response_model.dart';
import 'package:insta_soft_app/features/stores/data/models/inventory_count_response_model.dart';
import 'package:insta_soft_app/features/stores/data/models/item_purchase_totals_response_model.dart';
import 'package:insta_soft_app/features/stores/data/models/item_sales_totals_response_model.dart';
import 'package:insta_soft_app/features/stores/data/models/store_balance_response_model.dart';
import 'package:insta_soft_app/features/stores/data/models/store_movement_cost_response_model.dart';
import 'package:insta_soft_app/features/stores/data/models/store_movement_response_model.dart';
import 'package:insta_soft_app/features/stores/data/models/stock_stores_response_model.dart';

abstract class StoresRepo {
  Future<Either<Failure, StockStoresResponseModel>> getStockStores();

  Future<Either<Failure, InventoryCountResponseModel>> getInventoryCount({
    required String storeCode,
    required String unit,
    required bool includeZero,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, InventoryCostResponseModel>> getInventoryCost({
    required String storeCode,
    required String unit,
    required bool includeZero,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, InventoryCountResponseModel>> getInventoryDatedCount({
    required String storeCode,
    required String unit,
    required bool includeZero,
    int? period,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, InventoryCostResponseModel>> getInventoryDatedCost({
    required String storeCode,
    required String unit,
    required bool includeZero,
    int? period,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, StoreMovementResponseModel>> getStoreMovementCount({
    required String storeCode,
    required String unit,
    required bool includeZero,
    int? period,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, StoreMovementCostResponseModel>> getStoreMovementCost({
    required String storeCode,
    required String unit,
    required bool includeZero,
    int? period,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, StoreBalanceResponseModel>> getStoreBalances({
    required String storeCode,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, ItemSalesTotalsResponseModel>> getItemSalesTotals({
    int? period,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, ItemSalesTotalsResponseModel>>
  getItemSalesTotalsByUnit({
    int? period,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, ItemPurchaseTotalsResponseModel>>
  getItemPurchaseTotals({
    int? period,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });
}
