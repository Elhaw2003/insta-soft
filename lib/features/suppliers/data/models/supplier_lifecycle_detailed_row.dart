import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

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

  @JsonKey(fromJson: stringFromJson)
  final String date;
  @JsonKey(fromJson: stringFromJson)
  final String type;
  @JsonKey(name: 'invoice_number', fromJson: stringFromJson)
  final String invoiceNumber;
  @JsonKey(name: 'account_name', fromJson: stringFromJson)
  final String accountName;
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

  factory SupplierLifecycleDetailedRow.fromJson(Map<String, dynamic> json) =>
      _$SupplierLifecycleDetailedRowFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierLifecycleDetailedRowToJson(this);
}
