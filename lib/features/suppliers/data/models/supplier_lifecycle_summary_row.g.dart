// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_lifecycle_summary_row.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupplierLifecycleSummaryRow _$SupplierLifecycleSummaryRowFromJson(
  Map<String, dynamic> json,
) => SupplierLifecycleSummaryRow(
  itemCode: stringFromJson(json['item_code']),
  itemName: stringFromJson(json['item_name']),
  unit: stringFromJson(json['unit']),
  purchaseQty: numFromJson(json['purchase_qty']),
  purchaseReturnQty: numFromJson(json['purchase_return_qty']),
  netPurchases: numFromJson(json['net_purchases']),
  saleQty: numFromJson(json['sale_qty']),
  saleReturnQty: numFromJson(json['sale_return_qty']),
  netSales: numFromJson(json['net_sales']),
  remaining: numFromJson(json['remaining']),
  purchaseTotal: numFromJson(json['purchase_total']),
  saleTotal: numFromJson(json['sale_total']),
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
