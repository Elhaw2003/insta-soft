import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/features/home/data/models/reports_catalog_model.dart';

abstract class HomeRepo {
  Future<Either<Failure, ReportsCatalogModel>> getReportsCatalog({
    String? query,
  });
}
