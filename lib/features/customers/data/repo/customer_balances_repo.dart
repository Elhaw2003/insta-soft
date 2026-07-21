import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_balances_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_account_movement_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_earnings_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_stagnant_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_statistics_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_trial_balance_response_model.dart';

abstract class CustomerBalancesRepo {
  Future<Either<Failure, CustomerBalancesResponseModel>> getCustomerBalances({
    String? query,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, CustomerBalancesResponseModel>> getCustomerDebtors({
    String? query,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, CustomerBalancesResponseModel>> getCustomerCreditors({
    String? query,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, CustomerBalancesResponseModel>> getCustomerOverCredit({
    String? query,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, CustomerEarningsResponseModel>> getCustomerEarnings({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    String sort = 'desc',
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, CustomerStagnantResponseModel>> getCustomerStagnant({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, CustomerTrialBalanceResponseModel>>
  getCustomerTrialBalance({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, CustomerAccountMovementResponseModel>>
  getCustomerAccountMovement({
    required String code,
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, CustomerStatisticsModel>> getCustomerStatistics({
    required String code,
    int period = 4,
    String? dateFrom,
    String? dateTo,
  });
}
