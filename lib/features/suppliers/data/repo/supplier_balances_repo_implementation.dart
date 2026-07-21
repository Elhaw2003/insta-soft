import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/exceptions.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/core/errors/failure_mapper.dart';
import 'package:insta_soft_app/core/networking/api_consumer.dart';
import 'package:insta_soft_app/core/networking/end_points.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_balances_response_model.dart';
import 'package:insta_soft_app/features/suppliers/data/repo/supplier_balances_repo.dart';

class SupplierBalancesRepoImplementation implements SupplierBalancesRepo {
  SupplierBalancesRepoImplementation({required this.apiConsumer});

  final ApiConsumer apiConsumer;

  @override
  Future<Either<Failure, SupplierBalancesResponseModel>> getSupplierBalances({
    String? query,
    int page = 1,
    int perPage = 25,
  }) {
    return _getSupplierList(
      endpoint: EndPoints.supplierBalances,
      query: query,
      page: page,
      perPage: perPage,
    );
  }

  @override
  Future<Either<Failure, SupplierBalancesResponseModel>> getSupplierDebtors({
    String? query,
    int page = 1,
    int perPage = 25,
  }) {
    return _getSupplierList(
      endpoint: EndPoints.supplierDebtors,
      query: query,
      page: page,
      perPage: perPage,
    );
  }

  @override
  Future<Either<Failure, SupplierBalancesResponseModel>> getSupplierCreditors({
    String? query,
    int page = 1,
    int perPage = 25,
  }) {
    return _getSupplierList(
      endpoint: EndPoints.supplierCreditors,
      query: query,
      page: page,
      perPage: perPage,
    );
  }

  Future<Either<Failure, SupplierBalancesResponseModel>> _getSupplierList({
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
        throw ServerException(AppStrings.invalidSupplierBalancesResponse);
      }

      return Right(
        SupplierBalancesResponseModel.fromJson(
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
