import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/exceptions.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/core/errors/failure_mapper.dart';
import 'package:insta_soft_app/core/networking/api_consumer.dart';
import 'package:insta_soft_app/core/networking/end_points.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/home/data/models/reports_catalog_model.dart';
import 'package:insta_soft_app/features/home/data/repo/home_repo.dart';

class HomeRepoImplementation implements HomeRepo {
  HomeRepoImplementation({required this.apiConsumer});

  final ApiConsumer apiConsumer;

  @override
  Future<Either<Failure, ReportsCatalogModel>> getReportsCatalog({
    String? query,
  }) async {
    try {
      final trimmedQuery = query?.trim();
      final response = await apiConsumer.get(
        EndPoints.reportsCatalog,
        queryParameters: trimmedQuery == null || trimmedQuery.isEmpty
            ? null
            : {'q': trimmedQuery},
      );

      if (response is! Map) {
        throw ServerException(AppStrings.invalidCatalogResponse);
      }

      final responseMap = Map<String, dynamic>.from(response);
      final data = responseMap['data'];
      if (data is! Map) {
        throw ServerException(AppStrings.incompleteCatalogData);
      }

      final catalogModel = ReportsCatalogModel.fromJson(
        Map<String, dynamic>.from(data),
      );
      return Right(catalogModel);
    } on AppException catch (exception) {
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      return Left(UnexpectedFailure(error.toString()));
    }
  }
}
