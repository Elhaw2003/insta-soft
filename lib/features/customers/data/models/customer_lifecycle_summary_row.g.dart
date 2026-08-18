// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_lifecycle_summary_row.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerLifecycleSummaryRow _$CustomerLifecycleSummaryRowFromJson(
  Map<String, dynamic> json,
) => CustomerLifecycleSummaryRow(
  customerCode: stringFromJson(json['customer_code']),
  customerName: stringFromJson(json['customer_name']),
  itemCode: stringFromJson(json['item_code']),
  itemName: stringFromJson(json['item_name']),
  itemUnit: stringFromJson(json['item_unit']),
  soldQty: numFromJson(json['sold_qty']),
  returnedQty: numFromJson(json['returned_qty']),
  netQty: numFromJson(json['net_qty']),
  soldTotal: numFromJson(json['sold_total']),
);

Map<String, dynamic> _$CustomerLifecycleSummaryRowToJson(
  CustomerLifecycleSummaryRow instance,
) => <String, dynamic>{
  'customer_code': instance.customerCode,
  'customer_name': instance.customerName,
  'item_code': instance.itemCode,
  'item_name': instance.itemName,
  'item_unit': instance.itemUnit,
  'sold_qty': instance.soldQty,
  'returned_qty': instance.returnedQty,
  'net_qty': instance.netQty,
  'sold_total': instance.soldTotal,
};
