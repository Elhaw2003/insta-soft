// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_lifecycle_summary_row.dart';

CustomerLifecycleSummaryRow _$CustomerLifecycleSummaryRowFromJson(
  Map<String, dynamic> json,
) => CustomerLifecycleSummaryRow(
  customerCode: _stringFromJson(json['customer_code']),
  customerName: _stringFromJson(json['customer_name']),
  itemCode: _stringFromJson(json['item_code']),
  itemName: _stringFromJson(json['item_name']),
  itemUnit: _stringFromJson(json['item_unit']),
  soldQty: _numFromJson(json['sold_qty']),
  returnedQty: _numFromJson(json['returned_qty']),
  netQty: _numFromJson(json['net_qty']),
  soldTotal: _numFromJson(json['sold_total']),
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
