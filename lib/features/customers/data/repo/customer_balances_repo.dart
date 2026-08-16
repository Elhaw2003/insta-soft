import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_balances_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_account_movement_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_earnings_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_item_movement_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_lifecycle_mode.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_lifecycle_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_stagnant_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_statistics_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_trial_balance_response_model.dart';

abstract class CustomerBalancesRepo {
  Future<Either<Failure, CustomerBalancesResponseModel>> getCustomerBalances({
    String? query,
    int page = 1,
    int perPage = 25,
  });

  CustomerBalancesResponseModel? getCachedCustomerBalances();

  Future<Either<Failure, CustomerBalancesResponseModel>> getCustomerDebtors({
    String? query,
    int page = 1,
    int perPage = 25,
  });

  CustomerBalancesResponseModel? getCachedCustomerDebtors();

  Future<Either<Failure, CustomerBalancesResponseModel>> getCustomerCreditors({
    String? query,
    int page = 1,
    int perPage = 25,
  });

  CustomerBalancesResponseModel? getCachedCustomerCreditors();

  Future<Either<Failure, CustomerBalancesResponseModel>> getCustomerOverCredit({
    String? query,
    int page = 1,
    int perPage = 25,
  });

  CustomerBalancesResponseModel? getCachedCustomerOverCredit();

  Future<Either<Failure, CustomerEarningsResponseModel>> getCustomerEarnings({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    String sort = 'desc',
    int page = 1,
    int perPage = 25,
  });

  CustomerEarningsResponseModel? getCachedCustomerEarnings();

  Future<Either<Failure, CustomerStagnantResponseModel>> getCustomerStagnant({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  CustomerStagnantResponseModel? getCachedCustomerStagnant();

  Future<Either<Failure, CustomerTrialBalanceResponseModel>>
  getCustomerTrialBalance({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  CustomerTrialBalanceResponseModel? getCachedCustomerTrialBalance();

  Future<Either<Failure, CustomerAccountMovementResponseModel>>
  getCustomerAccountMovement({
    required String code,
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, CustomerItemMovementResponseModel>>
  getCustomerItemMovement({
    required String code,
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, CustomerItemMovementResponseModel>>
  getCustomerItemMovementByItem({
    required String code,
    required String itemCode,
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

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
  });

  Future<Either<Failure, CustomerStatisticsModel>> getCustomerStatistics({
    required String code,
    int period = 4,
    String? dateFrom,
    String? dateTo,
  });

  CustomerStatisticsModel? getCachedCustomerStatistics(String code);
}
