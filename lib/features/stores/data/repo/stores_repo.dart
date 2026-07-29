import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/features/stores/data/models/inventory_cost_response_model.dart';
import 'package:insta_soft_app/features/stores/data/models/inventory_count_response_model.dart';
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
}
