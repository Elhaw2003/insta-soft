import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'sales_invoice_model.g.dart';

@JsonSerializable()
class SalesInvoiceModel {
  const SalesInvoiceModel({
    required this.invoiceNumber,
    required this.accountName,
    required this.date,
    required this.beforeTotal,
    required this.discount,
    required this.tax,
    required this.total,
  });

  @JsonKey(name: 'invoice_number', fromJson: stringFromJson)
  final String invoiceNumber;
  @JsonKey(name: 'account_name', fromJson: stringFromJson)
  final String accountName;
  @JsonKey(fromJson: stringFromJson)
  final String date;
  @JsonKey(name: 'before_total', fromJson: numFromJson)
  final num beforeTotal;
  @JsonKey(fromJson: numFromJson)
  final num discount;
  @JsonKey(fromJson: numFromJson)
  final num tax;
  @JsonKey(fromJson: numFromJson)
  final num total;

  factory SalesInvoiceModel.fromJson(Map<String, dynamic> json) =>
      _$SalesInvoiceModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesInvoiceModelToJson(this);
}
