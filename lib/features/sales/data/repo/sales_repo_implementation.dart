import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/exceptions.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/core/errors/failure_mapper.dart';
import 'package:insta_soft_app/core/networking/api_consumer.dart';
import 'package:insta_soft_app/core/networking/end_points.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_invoices_response_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_items_movement_response_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_net_response_model.dart';
import 'package:insta_soft_app/features/sales/data/local/sales_local_data_source.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_session_detail_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_sessions_response_model.dart';
import 'package:insta_soft_app/features/sales/data/repo/sales_repo.dart';

class SalesRepoImplementation implements SalesRepo {
  SalesRepoImplementation({
    required this.apiConsumer,
    required this.localDataSource,
  });

  final ApiConsumer apiConsumer;
  final SalesLocalDataSource localDataSource;

  @override
  Future<Either<Failure, SalesInvoicesResponseModel>> getSalesInvoices({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  }) async {
    final hasCustomDates =
        dateFrom != null &&
        dateFrom.isNotEmpty &&
        dateTo != null &&
        dateTo.isNotEmpty;
    final shouldCache = page == 1 && !hasCustomDates && period == 4;

    try {
      final response = await apiConsumer.get(
        EndPoints.salesTotals,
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
        throw ServerException(AppStrings.invalidSalesInvoicesResponse);
      }

      final model = SalesInvoicesResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheSalesInvoices(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedSalesInvoices();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedSalesInvoices();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  SalesInvoicesResponseModel? getCachedSalesInvoices() {
    return localDataSource.getCachedSalesInvoices();
  }

  @override
  Future<Either<Failure, SalesNetResponseModel>> getSalesNet({
    String groupBy = 'day',
    bool includeReturns = true,
    int period = 4,
    String? dateFrom,
    String? dateTo,
  }) async {
    final hasCustomDates =
        dateFrom != null &&
        dateFrom.isNotEmpty &&
        dateTo != null &&
        dateTo.isNotEmpty;
    final shouldCache =
        !hasCustomDates &&
        period == 4 &&
        groupBy == 'day' &&
        includeReturns;

    try {
      final response = await apiConsumer.get(
        EndPoints.salesNet,
        queryParameters: {
          'group_by': groupBy,
          'include_returns': includeReturns,
          if (hasCustomDates) ...{
            'date_from': dateFrom,
            'date_to': dateTo,
          } else
            'period': period,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidSalesNetResponse);
      }

      final model = SalesNetResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheSalesNet(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedSalesNet();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedSalesNet();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  SalesNetResponseModel? getCachedSalesNet() {
    return localDataSource.getCachedSalesNet();
  }

  @override
  Future<Either<Failure, SalesNetResponseModel>> getSalesReturnsNet({
    String groupBy = 'day',
    int period = 4,
    String? dateFrom,
    String? dateTo,
  }) async {
    final hasCustomDates =
        dateFrom != null &&
        dateFrom.isNotEmpty &&
        dateTo != null &&
        dateTo.isNotEmpty;
    final shouldCache =
        !hasCustomDates && period == 4 && groupBy == 'day';

    try {
      final response = await apiConsumer.get(
        EndPoints.salesReturnsNet,
        queryParameters: {
          'group_by': groupBy,
          if (hasCustomDates) ...{
            'date_from': dateFrom,
            'date_to': dateTo,
          } else
            'period': period,
        },
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidSalesReturnsResponse);
      }

      final model = SalesNetResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheSalesReturns(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedSalesReturns();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedSalesReturns();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  SalesNetResponseModel? getCachedSalesReturns() {
    return localDataSource.getCachedSalesReturns();
  }

  @override
  Future<Either<Failure, SalesItemsMovementResponseModel>>
  getSalesItemsMovement({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  }) async {
    final hasCustomDates =
        dateFrom != null &&
        dateFrom.isNotEmpty &&
        dateTo != null &&
        dateTo.isNotEmpty;
    final shouldCache = page == 1 && !hasCustomDates && period == 4;

    try {
      final response = await apiConsumer.get(
        EndPoints.salesItemsMovement,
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
        throw ServerException(AppStrings.invalidSalesItemMovementResponse);
      }

      final model = SalesItemsMovementResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheSalesItemsMovement(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedSalesItemsMovement();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedSalesItemsMovement();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  SalesItemsMovementResponseModel? getCachedSalesItemsMovement() {
    return localDataSource.getCachedSalesItemsMovement();
  }

  @override
  Future<Either<Failure, SalesSessionsResponseModel>> getSalesSessions({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  }) async {
    final hasCustomDates =
        dateFrom != null &&
        dateFrom.isNotEmpty &&
        dateTo != null &&
        dateTo.isNotEmpty;
    final shouldCache = page == 1 && !hasCustomDates && period == 4;

    try {
      final response = await apiConsumer.get(
        EndPoints.salesSessions,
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
        throw ServerException(AppStrings.invalidSalesSessionsResponse);
      }

      final model = SalesSessionsResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );

      if (shouldCache) {
        await localDataSource.cacheSalesSessions(model);
      }

      return Right(model);
    } on AppException catch (exception) {
      if (shouldCache) {
        final cached = localDataSource.getCachedSalesSessions();
        if (cached != null) return Right(cached);
      }
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      if (shouldCache) {
        final cached = localDataSource.getCachedSalesSessions();
        if (cached != null) return Right(cached);
      }
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  SalesSessionsResponseModel? getCachedSalesSessions() {
    return localDataSource.getCachedSalesSessions();
  }

  @override
  Future<Either<Failure, SalesSessionDetailModel>> getSalesSessionDetail({
    required String num,
  }) async {
    try {
      final response = await apiConsumer.get(EndPoints.salesSessionDetail(num));

      if (response is! Map) {
        throw ServerException(AppStrings.invalidSalesSessionDetailResponse);
      }

      final parsed = SalesSessionDetailResponseModel.fromJson(
        Map<String, dynamic>.from(response),
      );
      return Right(parsed.data);
    } on AppException catch (exception) {
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      return Left(UnexpectedFailure(error.toString()));
    }
  }
}
