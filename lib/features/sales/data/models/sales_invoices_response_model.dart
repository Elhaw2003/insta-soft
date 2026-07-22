import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_invoice_model.dart';

part 'sales_invoices_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class SalesInvoicesResponseModel {
  const SalesInvoicesResponseModel({
    required this.data,
    required this.meta,
    required this.totals,
  });

  final List<SalesInvoiceModel> data;
  final SalesInvoicesMetaModel meta;
  final SalesInvoicesTotalsModel totals;

  factory SalesInvoicesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SalesInvoicesResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesInvoicesResponseModelToJson(this);
}

@JsonSerializable()
class SalesInvoicesMetaModel {
  const SalesInvoicesMetaModel({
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

  bool get hasNextPage => currentPage < lastPage;

  factory SalesInvoicesMetaModel.fromJson(Map<String, dynamic> json) =>
      _$SalesInvoicesMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesInvoicesMetaModelToJson(this);
}

@JsonSerializable()
class SalesInvoicesTotalsModel {
  const SalesInvoicesTotalsModel({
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

  factory SalesInvoicesTotalsModel.fromJson(Map<String, dynamic> json) =>
      _$SalesInvoicesTotalsModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesInvoicesTotalsModelToJson(this);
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
