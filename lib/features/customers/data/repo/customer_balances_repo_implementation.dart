import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/exceptions.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/core/errors/failure_mapper.dart';
import 'package:insta_soft_app/core/networking/api_consumer.dart';
import 'package:insta_soft_app/core/networking/end_points.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_account_movement_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_balances_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_earnings_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_stagnant_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_statistics_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_trial_balance_response_model.dart';
import 'package:insta_soft_app/features/customers/data/repo/customer_balances_repo.dart';

class CustomerBalancesRepoImplementation implements CustomerBalancesRepo {
  CustomerBalancesRepoImplementation({required this.apiConsumer});

  final ApiConsumer apiConsumer;

  @override
  Future<Either<Failure, CustomerBalancesResponseModel>> getCustomerBalances({
    String? query,
    int page = 1,
    int perPage = 25,
  }) {
    return _getCustomerList(
      endpoint: EndPoints.customerBalances,
      query: query,
      page: page,
      perPage: perPage,
    );
  }

  @override
  Future<Either<Failure, CustomerBalancesResponseModel>> getCustomerDebtors({
    String? query,
    int page = 1,
    int perPage = 25,
  }) {
    return _getCustomerList(
      endpoint: EndPoints.customerDebtors,
      query: query,
      page: page,
      perPage: perPage,
    );
  }

  @override
  Future<Either<Failure, CustomerBalancesResponseModel>> getCustomerCreditors({
    String? query,
    int page = 1,
    int perPage = 25,
  }) {
    return _getCustomerList(
      endpoint: EndPoints.customerCreditors,
      query: query,
      page: page,
      perPage: perPage,
    );
  }

  @override
  Future<Either<Failure, CustomerBalancesResponseModel>> getCustomerOverCredit({
    String? query,
    int page = 1,
    int perPage = 25,
  }) {
    return _getCustomerList(
      endpoint: EndPoints.customerOverCredit,
      query: query,
      page: page,
      perPage: perPage,
    );
  }

  @override
  Future<Either<Failure, CustomerEarningsResponseModel>> getCustomerEarnings({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    String sort = 'desc',
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final hasCustomDates =
          dateFrom != null &&
          dateFrom.isNotEmpty &&
          dateTo != null &&
          dateTo.isNotEmpty;

      final response = await apiConsumer.get(
        EndPoints.customerEarnings,
        queryParameters: {
          if (hasCustomDates) ...{
            'date_from': dateFrom,
            'date_to': dateTo,
          } else
            'period': period,
          'sort': sort,
          'page': page,
          'per_page': perPage,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidCustomerEarningsResponse);
      }

      return Right(
        CustomerEarningsResponseModel.fromJson(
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
  Future<Either<Failure, CustomerStagnantResponseModel>> getCustomerStagnant({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final hasCustomDates =
          dateFrom != null &&
          dateFrom.isNotEmpty &&
          dateTo != null &&
          dateTo.isNotEmpty;

      final response = await apiConsumer.get(
        EndPoints.customerStagnant,
        queryParameters: {
          if (hasCustomDates) ...{
            'date_from': dateFrom,
            'date_to': dateTo,
          } else
            'period': period,
          'page': page,
          'per_page': perPage,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidCustomerStagnantResponse);
      }

      return Right(
        CustomerStagnantResponseModel.fromJson(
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
  Future<Either<Failure, CustomerTrialBalanceResponseModel>>
  getCustomerTrialBalance({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final hasCustomDates =
          dateFrom != null &&
          dateFrom.isNotEmpty &&
          dateTo != null &&
          dateTo.isNotEmpty;

      final response = await apiConsumer.get(
        EndPoints.customerTrialBalance,
        queryParameters: {
          if (hasCustomDates) ...{
            'date_from': dateFrom,
            'date_to': dateTo,
          } else
            'period': period,
          'page': page,
          'per_page': perPage,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidCustomerTrialBalanceResponse);
      }

      return Right(
        CustomerTrialBalanceResponseModel.fromJson(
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
  Future<Either<Failure, CustomerStatisticsModel>> getCustomerStatistics({
    required String code,
    int period = 4,
    String? dateFrom,
    String? dateTo,
  }) async {
    try {
      final hasCustomDates =
          dateFrom != null &&
          dateFrom.isNotEmpty &&
          dateTo != null &&
          dateTo.isNotEmpty;

      final response = await apiConsumer.get(
        EndPoints.customerStatistics(code),
        queryParameters: {
          if (hasCustomDates) ...{
            'date_from': dateFrom,
            'date_to': dateTo,
          } else
            'period': period,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidCustomerStatisticsResponse);
      }

      final responseMap = Map<String, dynamic>.from(response);
      final data = responseMap['data'];
      if (data is! Map) {
        throw ServerException(AppStrings.invalidCustomerStatisticsResponse);
      }

      return Right(
        CustomerStatisticsModel.fromJson(Map<String, dynamic>.from(data)),
      );
    } on AppException catch (exception) {
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, CustomerAccountMovementResponseModel>>
  getCustomerAccountMovement({
    required String code,
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final hasCustomDates =
          dateFrom != null &&
          dateFrom.isNotEmpty &&
          dateTo != null &&
          dateTo.isNotEmpty;

      final response = await apiConsumer.get(
        EndPoints.customerAccountMovement(code),
        queryParameters: {
          if (hasCustomDates) ...{
            'date_from': dateFrom,
            'date_to': dateTo,
          } else
            'period': period,
          'page': page,
          'per_page': perPage,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidCustomerAccountMovementResponse);
      }

      return Right(
        CustomerAccountMovementResponseModel.fromJson(
          Map<String, dynamic>.from(response),
        ),
      );
    } on AppException catch (exception) {
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  Future<Either<Failure, CustomerBalancesResponseModel>> _getCustomerList({
    required String endpoint,
    String? query,
    int page = 1,
    int perPage = 25,
  }) async {
    try {
      final trimmedQuery = query?.trim();
      final response = await apiConsumer.get(
        endpoint,
        queryParameters: {
          'page': page,
          'per_page': perPage,
          if (trimmedQuery != null && trimmedQuery.isNotEmpty)
            'q': trimmedQuery,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidCustomerBalancesResponse);
      }

      return Right(
        CustomerBalancesResponseModel.fromJson(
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
