import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_invoices_response_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_item_totals_response_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_items_movement_response_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_net_response_model.dart';

abstract class PurchasesRepo {
  Future<Either<Failure, PurchaseInvoicesResponseModel>> getPurchaseInvoices({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  PurchaseInvoicesResponseModel? getCachedPurchaseInvoices();

  Future<Either<Failure, PurchaseNetResponseModel>> getPurchaseNet({
    String groupBy = 'day',
    bool includeReturns = false,
    int period = 4,
    String? dateFrom,
    String? dateTo,
  });

  PurchaseNetResponseModel? getCachedPurchaseNet();

  Future<Either<Failure, PurchaseInvoicesResponseModel>>
  getPurchaseReturnInvoices({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  PurchaseInvoicesResponseModel? getCachedPurchaseReturnInvoices();

  Future<Either<Failure, PurchaseNetResponseModel>> getPurchaseReturnsNet({
    String groupBy = 'day',
    int period = 4,
    String? dateFrom,
    String? dateTo,
  });

  PurchaseNetResponseModel? getCachedPurchaseReturnsNet();

  Future<Either<Failure, PurchaseItemsMovementResponseModel>>
  getPurchaseItemsMovement({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  PurchaseItemsMovementResponseModel? getCachedPurchaseItemsMovement();

  Future<Either<Failure, PurchaseItemsMovementResponseModel>>
  getPurchaseReturnItemsMovement({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  PurchaseItemsMovementResponseModel? getCachedPurchaseReturnItemsMovement();

  Future<Either<Failure, PurchaseItemTotalsResponseModel>>
  getPurchaseItemTotals({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  PurchaseItemTotalsResponseModel? getCachedPurchaseItemTotals();
}
