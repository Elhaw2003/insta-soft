import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/exceptions.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/core/errors/failure_mapper.dart';
import 'package:insta_soft_app/core/networking/api_consumer.dart';
import 'package:insta_soft_app/core/networking/end_points.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/installments/data/local/installments_local_data_source.dart';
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
  InstallmentsRepoImplementation({
    required this.apiConsumer,
    required this.localDataSource,
  });

  final ApiConsumer apiConsumer;
  final InstallmentsLocalDataSource localDataSource;

  @override
  Future<Either<Failure, DueInstallmentsResponseModel>> getDueInstallments({
    int page = 1,
    int perPage = 25,
  }) async {
    final shouldCache = page == 1;

    try {
      final response = await apiConsumer.get(
        EndPoints.installmentsDue,
        queryParameters: {'page': page, 'per_page': perPage},
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidDueInstallmentsResponse);
      }

      final model = DueInstallmentsResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheDueInstallments(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedDueInstallments();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedDueInstallments();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  DueInstallmentsResponseModel? getCachedDueInstallments() {
    return localDataSource.getCachedDueInstallments();
  }

  @override
  Future<Either<Failure, InstallmentStatementsResponseModel>>
  getInstallmentStatements({int page = 1, int perPage = 25}) async {
    final shouldCache = page == 1;

    try {
      final response = await apiConsumer.get(
        EndPoints.installmentsStatements,
        queryParameters: {'page': page, 'per_page': perPage},
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidInstallmentStatementsResponse);
      }

      final model = InstallmentStatementsResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheInstallmentStatements(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedInstallmentStatements();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedInstallmentStatements();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  InstallmentStatementsResponseModel? getCachedInstallmentStatements() {
    return localDataSource.getCachedInstallmentStatements();
  }

  @override
  Future<Either<Failure, OverdueInstallmentsResponseModel>>
  getOverdueInstallments({int page = 1, int perPage = 25}) async {
    final shouldCache = page == 1;

    try {
      final response = await apiConsumer.get(
        EndPoints.installmentsOverdue,
        queryParameters: {'page': page, 'per_page': perPage},
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidOverdueInstallmentsResponse);
      }

      final model = OverdueInstallmentsResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheOverdueInstallments(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedOverdueInstallments();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedOverdueInstallments();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  OverdueInstallmentsResponseModel? getCachedOverdueInstallments() {
    return localDataSource.getCachedOverdueInstallments();
  }

  @override
  Future<Either<Failure, ExpectedRevenueResponseModel>> getExpectedRevenue({
    int page = 1,
    int perPage = 25,
  }) async {
    final shouldCache = page == 1;

    try {
      final response = await apiConsumer.get(
        EndPoints.installmentsExpectedRevenue,
        queryParameters: {'page': page, 'per_page': perPage},
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidExpectedRevenueResponse);
      }

      final model = ExpectedRevenueResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheExpectedRevenue(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedExpectedRevenue();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedExpectedRevenue();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  ExpectedRevenueResponseModel? getCachedExpectedRevenue() {
    return localDataSource.getCachedExpectedRevenue();
  }

  @override
  Future<Either<Failure, ActiveContractsResponseModel>> getActiveContracts({
    int page = 1,
    int perPage = 25,
  }) async {
    final shouldCache = page == 1;

    try {
      final response = await apiConsumer.get(
        EndPoints.installmentsActiveContracts,
        queryParameters: {'page': page, 'per_page': perPage},
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidActiveContractsResponse);
      }

      final model = ActiveContractsResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheActiveContracts(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedActiveContracts();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedActiveContracts();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  ActiveContractsResponseModel? getCachedActiveContracts() {
    return localDataSource.getCachedActiveContracts();
  }

  @override
  Future<Either<Failure, InstallmentProfitResponseModel>> getInstallmentProfit({
    int page = 1,
    int perPage = 25,
  }) async {
    final shouldCache = page == 1;

    try {
      final response = await apiConsumer.get(
        EndPoints.installmentsProfit,
        queryParameters: {'page': page, 'per_page': perPage},
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidInstallmentProfitResponse);
      }

      final model = InstallmentProfitResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheInstallmentProfit(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedInstallmentProfit();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedInstallmentProfit();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  InstallmentProfitResponseModel? getCachedInstallmentProfit() {
    return localDataSource.getCachedInstallmentProfit();
  }

  @override
  Future<Either<Failure, GuarantorsResponseModel>> getGuarantors({
    int page = 1,
    int perPage = 25,
  }) async {
    final shouldCache = page == 1;

    try {
      final response = await apiConsumer.get(
        EndPoints.installmentsGuarantors,
        queryParameters: {'page': page, 'per_page': perPage},
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidGuarantorsResponse);
      }

      final model = GuarantorsResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheGuarantors(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedGuarantors();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedGuarantors();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  GuarantorsResponseModel? getCachedGuarantors() {
    return localDataSource.getCachedGuarantors();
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
