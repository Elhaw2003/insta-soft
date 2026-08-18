import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'customer_lifecycle_detailed_row.g.dart';

@JsonSerializable()
class CustomerLifecycleDetailedRow {
  const CustomerLifecycleDetailedRow({
    required this.date,
    required this.type,
    required this.invoiceNumber,
    required this.customerName,
    required this.itemCode,
    required this.itemName,
    required this.unit,
    required this.qty,
    required this.price,
    required this.total,
    required this.invoiceTotal,
    required this.invoicePaid,
    required this.invoiceResidual,
    required this.paymentType,
    this.stockBalanceAfter,
  });

  @JsonKey(fromJson: stringFromJson)
  final String date;
  @JsonKey(fromJson: stringFromJson)
  final String type;
  @JsonKey(name: 'invoice_number', fromJson: stringFromJson)
  final String invoiceNumber;
  @JsonKey(name: 'customer_name', fromJson: stringFromJson)
  final String customerName;
  @JsonKey(name: 'item_code', fromJson: stringFromJson)
  final String itemCode;
  @JsonKey(name: 'item_name', fromJson: stringFromJson)
  final String itemName;
  @JsonKey(fromJson: stringFromJson)
  final String unit;
  @JsonKey(fromJson: numFromJson)
  final num qty;
  @JsonKey(fromJson: numFromJson)
  final num price;
  @JsonKey(fromJson: numFromJson)
  final num total;
  @JsonKey(name: 'invoice_total', fromJson: numFromJson)
  final num invoiceTotal;
  @JsonKey(name: 'invoice_paid', fromJson: numFromJson)
  final num invoicePaid;
  @JsonKey(name: 'invoice_residual', fromJson: numFromJson)
  final num invoiceResidual;
  @JsonKey(name: 'payment_type', fromJson: stringFromJson)
  final String paymentType;
  @JsonKey(name: 'stock_balance_after', fromJson: nullableNumFromJson)
  final num? stockBalanceAfter;

  factory CustomerLifecycleDetailedRow.fromJson(Map<String, dynamic> json) =>
      _$CustomerLifecycleDetailedRowFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerLifecycleDetailedRowToJson(this);
}
