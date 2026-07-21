import 'package:json_annotation/json_annotation.dart';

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

  @JsonKey(fromJson: _stringFromJson)
  final String date;
  @JsonKey(fromJson: _stringFromJson)
  final String type;
  @JsonKey(name: 'invoice_number', fromJson: _stringFromJson)
  final String invoiceNumber;
  @JsonKey(name: 'customer_name', fromJson: _stringFromJson)
  final String customerName;
  @JsonKey(name: 'item_code', fromJson: _stringFromJson)
  final String itemCode;
  @JsonKey(name: 'item_name', fromJson: _stringFromJson)
  final String itemName;
  @JsonKey(fromJson: _stringFromJson)
  final String unit;
  @JsonKey(fromJson: _numFromJson)
  final num qty;
  @JsonKey(fromJson: _numFromJson)
  final num price;
  @JsonKey(fromJson: _numFromJson)
  final num total;
  @JsonKey(name: 'invoice_total', fromJson: _numFromJson)
  final num invoiceTotal;
  @JsonKey(name: 'invoice_paid', fromJson: _numFromJson)
  final num invoicePaid;
  @JsonKey(name: 'invoice_residual', fromJson: _numFromJson)
  final num invoiceResidual;
  @JsonKey(name: 'payment_type', fromJson: _stringFromJson)
  final String paymentType;
  @JsonKey(name: 'stock_balance_after', fromJson: _nullableNumFromJson)
  final num? stockBalanceAfter;

  factory CustomerLifecycleDetailedRow.fromJson(Map<String, dynamic> json) =>
      _$CustomerLifecycleDetailedRowFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerLifecycleDetailedRowToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}

num? _nullableNumFromJson(dynamic value) {
  if (value == null) return null;
  if (value is num) return value;
  if (value is String) return num.tryParse(value);
  return null;
}
