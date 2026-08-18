import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'supplier_lifecycle_summary_row.g.dart';

@JsonSerializable()
class SupplierLifecycleSummaryRow {
  const SupplierLifecycleSummaryRow({
    required this.itemCode,
    required this.itemName,
    required this.unit,
    required this.purchaseQty,
    required this.purchaseReturnQty,
    required this.netPurchases,
    required this.saleQty,
    required this.saleReturnQty,
    required this.netSales,
    required this.remaining,
    required this.purchaseTotal,
    required this.saleTotal,
  });

  @JsonKey(name: 'item_code', fromJson: stringFromJson)
  final String itemCode;
  @JsonKey(name: 'item_name', fromJson: stringFromJson)
  final String itemName;
  @JsonKey(fromJson: stringFromJson)
  final String unit;
  @JsonKey(name: 'purchase_qty', fromJson: numFromJson)
  final num purchaseQty;
  @JsonKey(name: 'purchase_return_qty', fromJson: numFromJson)
  final num purchaseReturnQty;
  @JsonKey(name: 'net_purchases', fromJson: numFromJson)
  final num netPurchases;
  @JsonKey(name: 'sale_qty', fromJson: numFromJson)
  final num saleQty;
  @JsonKey(name: 'sale_return_qty', fromJson: numFromJson)
  final num saleReturnQty;
  @JsonKey(name: 'net_sales', fromJson: numFromJson)
  final num netSales;
  @JsonKey(fromJson: numFromJson)
  final num remaining;
  @JsonKey(name: 'purchase_total', fromJson: numFromJson)
  final num purchaseTotal;
  @JsonKey(name: 'sale_total', fromJson: numFromJson)
  final num saleTotal;

  factory SupplierLifecycleSummaryRow.fromJson(Map<String, dynamic> json) =>
      _$SupplierLifecycleSummaryRowFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierLifecycleSummaryRowToJson(this);
}
