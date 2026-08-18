import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_invoice_model.dart';

part 'purchase_invoices_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PurchaseInvoicesResponseModel {
  const PurchaseInvoicesResponseModel({
    required this.data,
    required this.meta,
    required this.totals,
  });

  final List<PurchaseInvoiceModel> data;
  final PurchaseInvoicesMetaModel meta;
  final PurchaseInvoicesTotalsModel totals;

  factory PurchaseInvoicesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseInvoicesResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseInvoicesResponseModelToJson(this);
}

@JsonSerializable()
class PurchaseInvoicesMetaModel {
  const PurchaseInvoicesMetaModel({
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
  });

  @JsonKey(name: 'current_page', fromJson: intFromJson)
  final int currentPage;
  @JsonKey(name: 'last_page', fromJson: intFromJson)
  final int lastPage;
  @JsonKey(name: 'per_page', fromJson: intFromJson)
  final int perPage;
  @JsonKey(fromJson: intFromJson)
  final int total;

  factory PurchaseInvoicesMetaModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseInvoicesMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseInvoicesMetaModelToJson(this);
}

@JsonSerializable()
class PurchaseInvoicesTotalsModel {
  const PurchaseInvoicesTotalsModel({
    required this.beforeTotal,
    required this.discount,
    required this.tax,
    required this.total,
  });

  @JsonKey(name: 'before_total', fromJson: numFromJson)
  final num beforeTotal;
  @JsonKey(fromJson: numFromJson)
  final num discount;
  @JsonKey(fromJson: numFromJson)
  final num tax;
  @JsonKey(fromJson: numFromJson)
  final num total;

  factory PurchaseInvoicesTotalsModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseInvoicesTotalsModelFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseInvoicesTotalsModelToJson(this);
}
