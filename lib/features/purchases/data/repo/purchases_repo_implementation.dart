import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/exceptions.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/core/errors/failure_mapper.dart';
import 'package:insta_soft_app/core/networking/api_consumer.dart';
import 'package:insta_soft_app/core/networking/end_points.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_invoices_response_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_item_totals_response_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_items_movement_response_model.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_net_response_model.dart';
import 'package:insta_soft_app/features/purchases/data/repo/purchases_repo.dart';

class PurchasesRepoImplementation implements PurchasesRepo {
  PurchasesRepoImplementation({required this.apiConsumer});

  final ApiConsumer apiConsumer;

  @override
  Future<Either<Failure, PurchaseInvoicesResponseModel>> getPurchaseInvoices({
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
        EndPoints.purchasesTotals,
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
        throw ServerException(AppStrings.invalidPurchaseInvoicesResponse);
      }

      return Right(
        PurchaseInvoicesResponseModel.fromJson(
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
  Future<Either<Failure, PurchaseNetResponseModel>> getPurchaseNet({
    String groupBy = 'day',
    bool includeReturns = false,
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
        EndPoints.purchasesNet,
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
        throw ServerException(AppStrings.invalidPurchaseNetResponse);
      }

      return Right(
        PurchaseNetResponseModel.fromJson(Map<String, dynamic>.from(response)),
      );
    } on AppException catch (exception) {
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, PurchaseInvoicesResponseModel>>
  getPurchaseReturnInvoices({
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
        EndPoints.purchasesReturnsTotals,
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
        throw ServerException(AppStrings.invalidPurchaseReturnInvoicesResponse);
      }

      return Right(
        PurchaseInvoicesResponseModel.fromJson(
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
  Future<Either<Failure, PurchaseNetResponseModel>> getPurchaseReturnsNet({
    String groupBy = 'day',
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
        EndPoints.purchasesReturnsNet,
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
        throw ServerException(AppStrings.invalidPurchaseReturnsNetResponse);
      }

      return Right(
        PurchaseNetResponseModel.fromJson(Map<String, dynamic>.from(response)),
      );
    } on AppException catch (exception) {
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, PurchaseItemsMovementResponseModel>>
  getPurchaseItemsMovement({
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
        EndPoints.purchasesItemsMovement,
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
        throw ServerException(AppStrings.invalidPurchaseItemMovementResponse);
      }

      return Right(
        PurchaseItemsMovementResponseModel.fromJson(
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
  Future<Either<Failure, PurchaseItemsMovementResponseModel>>
  getPurchaseReturnItemsMovement({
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
        EndPoints.purchasesReturnsItemsMovement,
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
        throw ServerException(
          AppStrings.invalidPurchaseReturnItemMovementResponse,
        );
      }

      return Right(
        PurchaseItemsMovementResponseModel.fromJson(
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
  Future<Either<Failure, PurchaseItemTotalsResponseModel>>
  getPurchaseItemTotals({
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
        EndPoints.itemsPurchaseTotals,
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
        throw ServerException(AppStrings.invalidPurchaseItemTotalsResponse);
      }

      return Right(
        PurchaseItemTotalsResponseModel.fromJson(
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
