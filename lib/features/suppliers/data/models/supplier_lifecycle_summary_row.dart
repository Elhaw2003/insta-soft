import 'package:json_annotation/json_annotation.dart';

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

  @JsonKey(name: 'item_code', fromJson: _stringFromJson)
  final String itemCode;
  @JsonKey(name: 'item_name', fromJson: _stringFromJson)
  final String itemName;
  @JsonKey(fromJson: _stringFromJson)
  final String unit;
  @JsonKey(name: 'purchase_qty', fromJson: _numFromJson)
  final num purchaseQty;
  @JsonKey(name: 'purchase_return_qty', fromJson: _numFromJson)
  final num purchaseReturnQty;
  @JsonKey(name: 'net_purchases', fromJson: _numFromJson)
  final num netPurchases;
  @JsonKey(name: 'sale_qty', fromJson: _numFromJson)
  final num saleQty;
  @JsonKey(name: 'sale_return_qty', fromJson: _numFromJson)
  final num saleReturnQty;
  @JsonKey(name: 'net_sales', fromJson: _numFromJson)
  final num netSales;
  @JsonKey(fromJson: _numFromJson)
  final num remaining;
  @JsonKey(name: 'purchase_total', fromJson: _numFromJson)
  final num purchaseTotal;
  @JsonKey(name: 'sale_total', fromJson: _numFromJson)
  final num saleTotal;

  factory SupplierLifecycleSummaryRow.fromJson(Map<String, dynamic> json) =>
      _$SupplierLifecycleSummaryRowFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierLifecycleSummaryRowToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
