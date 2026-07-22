import 'package:json_annotation/json_annotation.dart';

part 'supplier_lifecycle_detailed_row.g.dart';

@JsonSerializable()
class SupplierLifecycleDetailedRow {
  const SupplierLifecycleDetailedRow({
    required this.date,
    required this.type,
    required this.invoiceNumber,
    required this.accountName,
    required this.itemCode,
    required this.itemName,
    required this.unit,
    required this.qty,
    required this.price,
    required this.total,
  });

  @JsonKey(fromJson: _stringFromJson)
  final String date;
  @JsonKey(fromJson: _stringFromJson)
  final String type;
  @JsonKey(name: 'invoice_number', fromJson: _stringFromJson)
  final String invoiceNumber;
  @JsonKey(name: 'account_name', fromJson: _stringFromJson)
  final String accountName;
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

  factory SupplierLifecycleDetailedRow.fromJson(Map<String, dynamic> json) =>
      _$SupplierLifecycleDetailedRowFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierLifecycleDetailedRowToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
