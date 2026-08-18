import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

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

  @JsonKey(name: 'customer_code', fromJson: stringFromJson)
  final String customerCode;
  @JsonKey(name: 'customer_name', fromJson: stringFromJson)
  final String customerName;
  @JsonKey(name: 'item_code', fromJson: stringFromJson)
  final String itemCode;
  @JsonKey(name: 'item_name', fromJson: stringFromJson)
  final String itemName;
  @JsonKey(name: 'item_unit', fromJson: stringFromJson)
  final String itemUnit;
  @JsonKey(name: 'sold_qty', fromJson: numFromJson)
  final num soldQty;
  @JsonKey(name: 'returned_qty', fromJson: numFromJson)
  final num returnedQty;
  @JsonKey(name: 'net_qty', fromJson: numFromJson)
  final num netQty;
  @JsonKey(name: 'sold_total', fromJson: numFromJson)
  final num soldTotal;

  factory CustomerLifecycleSummaryRow.fromJson(Map<String, dynamic> json) =>
      _$CustomerLifecycleSummaryRowFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerLifecycleSummaryRowToJson(this);
}
