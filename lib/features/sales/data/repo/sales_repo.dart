import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_invoices_response_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_items_movement_response_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_net_response_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_session_detail_model.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_sessions_response_model.dart';

abstract class SalesRepo {
  Future<Either<Failure, SalesInvoicesResponseModel>> getSalesInvoices({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  SalesInvoicesResponseModel? getCachedSalesInvoices();

  Future<Either<Failure, SalesNetResponseModel>> getSalesNet({
    String groupBy = 'day',
    bool includeReturns = true,
    int period = 4,
    String? dateFrom,
    String? dateTo,
  });

  SalesNetResponseModel? getCachedSalesNet();

  Future<Either<Failure, SalesNetResponseModel>> getSalesReturnsNet({
    String groupBy = 'day',
    int period = 4,
    String? dateFrom,
    String? dateTo,
  });

  SalesNetResponseModel? getCachedSalesReturns();

  Future<Either<Failure, SalesItemsMovementResponseModel>>
  getSalesItemsMovement({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  SalesItemsMovementResponseModel? getCachedSalesItemsMovement();

  Future<Either<Failure, SalesSessionsResponseModel>> getSalesSessions({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });

  SalesSessionsResponseModel? getCachedSalesSessions();

  Future<Either<Failure, SalesSessionDetailModel>> getSalesSessionDetail({
    required String num,
  });
}
