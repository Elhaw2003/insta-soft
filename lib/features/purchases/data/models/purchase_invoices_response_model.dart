import 'package:json_annotation/json_annotation.dart';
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

  @JsonKey(name: 'current_page', fromJson: _intFromJson)
  final int currentPage;
  @JsonKey(name: 'last_page', fromJson: _intFromJson)
  final int lastPage;
  @JsonKey(name: 'per_page', fromJson: _intFromJson)
  final int perPage;
  @JsonKey(fromJson: _intFromJson)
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

  @JsonKey(name: 'before_total', fromJson: _numFromJson)
  final num beforeTotal;
  @JsonKey(fromJson: _numFromJson)
  final num discount;
  @JsonKey(fromJson: _numFromJson)
  final num tax;
  @JsonKey(fromJson: _numFromJson)
  final num total;

  factory PurchaseInvoicesTotalsModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseInvoicesTotalsModelFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseInvoicesTotalsModelToJson(this);
}

int _intFromJson(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
