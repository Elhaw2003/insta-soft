import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/features/installments/data/models/active_contracts_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/due_installments_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/expected_revenue_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/guarantor_detail_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/guarantors_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_profit_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_statements_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/overdue_installments_response_model.dart';

abstract class InstallmentsRepo {
  Future<Either<Failure, DueInstallmentsResponseModel>> getDueInstallments({
    int page = 1,
    int perPage = 25,
  });

  DueInstallmentsResponseModel? getCachedDueInstallments();

  Future<Either<Failure, InstallmentStatementsResponseModel>>
  getInstallmentStatements({int page = 1, int perPage = 25});

  InstallmentStatementsResponseModel? getCachedInstallmentStatements();

  Future<Either<Failure, OverdueInstallmentsResponseModel>>
  getOverdueInstallments({int page = 1, int perPage = 25});

  OverdueInstallmentsResponseModel? getCachedOverdueInstallments();

  Future<Either<Failure, ExpectedRevenueResponseModel>> getExpectedRevenue({
    int page = 1,
    int perPage = 25,
  });

  ExpectedRevenueResponseModel? getCachedExpectedRevenue();

  Future<Either<Failure, ActiveContractsResponseModel>> getActiveContracts({
    int page = 1,
    int perPage = 25,
  });

  ActiveContractsResponseModel? getCachedActiveContracts();

  Future<Either<Failure, InstallmentProfitResponseModel>> getInstallmentProfit({
    int page = 1,
    int perPage = 25,
  });

  InstallmentProfitResponseModel? getCachedInstallmentProfit();

  Future<Either<Failure, GuarantorsResponseModel>> getGuarantors({
    int page = 1,
    int perPage = 25,
  });

  GuarantorsResponseModel? getCachedGuarantors();

  Future<Either<Failure, GuarantorDetailResponseModel>> getGuarantorDetail({
    required String guarantorCode,
    int page = 1,
    int perPage = 25,
  });
}
