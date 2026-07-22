// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_lifecycle_summary_row.dart';

SupplierLifecycleSummaryRow _$SupplierLifecycleSummaryRowFromJson(
  Map<String, dynamic> json,
) => SupplierLifecycleSummaryRow(
  itemCode: _stringFromJson(json['item_code']),
  itemName: _stringFromJson(json['item_name']),
  unit: _stringFromJson(json['unit']),
  purchaseQty: _numFromJson(json['purchase_qty']),
  purchaseReturnQty: _numFromJson(json['purchase_return_qty']),
  netPurchases: _numFromJson(json['net_purchases']),
  saleQty: _numFromJson(json['sale_qty']),
  saleReturnQty: _numFromJson(json['sale_return_qty']),
  netSales: _numFromJson(json['net_sales']),
  remaining: _numFromJson(json['remaining']),
  purchaseTotal: _numFromJson(json['purchase_total']),
  saleTotal: _numFromJson(json['sale_total']),
);

Map<String, dynamic> _$SupplierLifecycleSummaryRowToJson(
  SupplierLifecycleSummaryRow instance,
) => <String, dynamic>{
  'item_code': instance.itemCode,
  'item_name': instance.itemName,
  'unit': instance.unit,
  'purchase_qty': instance.purchaseQty,
  'purchase_return_qty': instance.purchaseReturnQty,
  'net_purchases': instance.netPurchases,
  'sale_qty': instance.saleQty,
  'sale_return_qty': instance.saleReturnQty,
  'net_sales': instance.netSales,
  'remaining': instance.remaining,
  'purchase_total': instance.purchaseTotal,
  'sale_total': instance.saleTotal,
};
