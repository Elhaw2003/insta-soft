import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_balances_response_model.dart';

abstract class SupplierBalancesRepo {
  Future<Either<Failure, SupplierBalancesResponseModel>> getSupplierBalances({
    String? query,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, SupplierBalancesResponseModel>> getSupplierDebtors({
    String? query,
    int page = 1,
    int perPage = 25,
  });

  Future<Either<Failure, SupplierBalancesResponseModel>> getSupplierCreditors({
    String? query,
    int page = 1,
    int perPage = 25,
  });
}
