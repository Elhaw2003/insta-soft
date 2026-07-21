import 'package:json_annotation/json_annotation.dart';

part 'customer_lifecycle_summary_row.g.dart';

@JsonSerializable()
class CustomerLifecycleSummaryRow {
  const CustomerLifecycleSummaryRow({
    required this.customerCode,
    required this.customerName,
    required this.itemCode,
    required this.itemName,
    required this.itemUnit,
    required this.soldQty,
    required this.returnedQty,
    required this.netQty,
    required this.soldTotal,
  });

  @JsonKey(name: 'customer_code', fromJson: _stringFromJson)
  final String customerCode;
  @JsonKey(name: 'customer_name', fromJson: _stringFromJson)
  final String customerName;
  @JsonKey(name: 'item_code', fromJson: _stringFromJson)
  final String itemCode;
  @JsonKey(name: 'item_name', fromJson: _stringFromJson)
  final String itemName;
  @JsonKey(name: 'item_unit', fromJson: _stringFromJson)
  final String itemUnit;
  @JsonKey(name: 'sold_qty', fromJson: _numFromJson)
  final num soldQty;
  @JsonKey(name: 'returned_qty', fromJson: _numFromJson)
  final num returnedQty;
  @JsonKey(name: 'net_qty', fromJson: _numFromJson)
  final num netQty;
  @JsonKey(name: 'sold_total', fromJson: _numFromJson)
  final num soldTotal;

  factory CustomerLifecycleSummaryRow.fromJson(Map<String, dynamic> json) =>
      _$CustomerLifecycleSummaryRowFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerLifecycleSummaryRowToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
