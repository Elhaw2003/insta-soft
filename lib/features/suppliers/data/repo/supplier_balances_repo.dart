import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_account_movement_response_model.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_balances_response_model.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_item_movement_response_model.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_lifecycle_mode.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_lifecycle_response_model.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_trial_balance_response_model.dart';

abstract class SupplierBalancesRepo {
  Future<Either<Failure, SupplierBalancesResponseModel>> getSupplierBalances({
    String? query,
    int page = 1,
    int perPage = 25,
  });

  SupplierBalancesResponseModel? getCachedSupplierBalances();

  Future<Either<Failure, SupplierBalancesResponseModel>> getSupplierDebtors({
    String? query,
    int page = 1,
    int perPage = 25,
  });

  SupplierBalancesResponseModel? getCachedSupplierDebtors();

  Future<Either<Failure, SupplierBalancesResponseModel>> getSupplierCreditors({
    String? query,
    int page = 1,
    int perPage = 25,
  });

  SupplierBalancesResponseModel? getCachedSupplierCreditors();

  Future<Either<Failure, SupplierBalancesResponseModel>> getSupplierOverCredit({
    String? query,
    int page = 1,
    int perPage = 25,
  });

  SupplierBalancesResponseModel? getCachedSupplierOverCredit();

  Future<Either<Failure, SupplierTrialBalanceResponseModel>>
  getSupplierTrialBalance({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  SupplierTrialBalanceResponseModel? getCachedSupplierTrialBalance();

  Future<Either<Failure, SupplierAccountMovementResponseModel>>
  getSupplierAccountMovement({
    required String code,
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, SupplierItemMovementResponseModel>>
  getSupplierItemMovement({
    required String code,
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, SupplierItemMovementResponseModel>>
  getSupplierItemMovementByItem({
    required String code,
    required String itemCode,
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, SupplierLifecycleResponseModel>> getSupplierLifecycle({
    required String supplierCode,
    required String itemCode,
    required SupplierLifecycleMode mode,
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });
}
