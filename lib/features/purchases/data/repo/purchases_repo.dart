import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_invoices_response_model.dart';

abstract class PurchasesRepo {
  Future<Either<Failure, PurchaseInvoicesResponseModel>> getPurchaseInvoices({
    int period = 4,
    String? dateFrom,
    String? dateTo,
    int page = 1,
    int perPage = 25,
  });
}
