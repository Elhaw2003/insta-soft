import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/exceptions.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/core/errors/failure_mapper.dart';
import 'package:insta_soft_app/core/networking/api_consumer.dart';
import 'package:insta_soft_app/core/networking/end_points.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/installments/data/models/active_contracts_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/due_installments_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/expected_revenue_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/guarantor_detail_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/guarantors_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_profit_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_statements_response_model.dart';
import 'package:insta_soft_app/features/installments/data/models/overdue_installments_response_model.dart';
import 'package:insta_soft_app/features/installments/data/repo/installments_repo.dart';

class InstallmentsRepoImplementation implements InstallmentsRepo {
  InstallmentsRepoImplementation({required this.apiConsumer});

  final ApiConsumer apiConsumer;

  @override
  Future<Either<Failure, DueInstallmentsResponseModel>> getDueInstallments({
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final response = await apiConsumer.get(
        EndPoints.installmentsDue,
        queryParameters: {'page': page, 'per_page': perPage},
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidDueInstallmentsResponse);
      }

      return Right(
        DueInstallmentsResponseModel.fromJson(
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
  Future<Either<Failure, InstallmentStatementsResponseModel>>
  getInstallmentStatements({int page = 1, int perPage = 25}) async {
    try {
      final response = await apiConsumer.get(
        EndPoints.installmentsStatements,
        queryParameters: {'page': page, 'per_page': perPage},
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidInstallmentStatementsResponse);
      }

      return Right(
        InstallmentStatementsResponseModel.fromJson(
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
  Future<Either<Failure, OverdueInstallmentsResponseModel>>
  getOverdueInstallments({int page = 1, int perPage = 25}) async {
    try {
      final response = await apiConsumer.get(
        EndPoints.installmentsOverdue,
        queryParameters: {'page': page, 'per_page': perPage},
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidOverdueInstallmentsResponse);
      }

      return Right(
        OverdueInstallmentsResponseModel.fromJson(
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
  Future<Either<Failure, ExpectedRevenueResponseModel>> getExpectedRevenue({
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final response = await apiConsumer.get(
        EndPoints.installmentsExpectedRevenue,
        queryParameters: {'page': page, 'per_page': perPage},
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidExpectedRevenueResponse);
      }

      return Right(
        ExpectedRevenueResponseModel.fromJson(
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
  Future<Either<Failure, ActiveContractsResponseModel>> getActiveContracts({
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final response = await apiConsumer.get(
        EndPoints.installmentsActiveContracts,
        queryParameters: {'page': page, 'per_page': perPage},
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidActiveContractsResponse);
      }

      return Right(
        ActiveContractsResponseModel.fromJson(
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
  Future<Either<Failure, InstallmentProfitResponseModel>> getInstallmentProfit({
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final response = await apiConsumer.get(
        EndPoints.installmentsProfit,
        queryParameters: {'page': page, 'per_page': perPage},
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidInstallmentProfitResponse);
      }

      return Right(
        InstallmentProfitResponseModel.fromJson(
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
  Future<Either<Failure, GuarantorsResponseModel>> getGuarantors({
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final response = await apiConsumer.get(
        EndPoints.installmentsGuarantors,
        queryParameters: {'page': page, 'per_page': perPage},
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidGuarantorsResponse);
      }

      return Right(
        GuarantorsResponseModel.fromJson(Map<String, dynamic>.from(response)),
      );
    } on AppException catch (exception) {
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, GuarantorDetailResponseModel>> getGuarantorDetail({
    required String guarantorCode,
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final response = await apiConsumer.get(
        EndPoints.installmentsGuarantorDetail(guarantorCode),
        queryParameters: {'page': page, 'per_page': perPage},
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidGuarantorDetailResponse);
      }

      return Right(
        GuarantorDetailResponseModel.fromJson(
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
