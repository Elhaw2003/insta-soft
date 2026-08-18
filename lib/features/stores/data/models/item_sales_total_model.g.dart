// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_sales_total_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ItemSalesTotalModel _$ItemSalesTotalModelFromJson(Map<String, dynamic> json) =>
    ItemSalesTotalModel(
      itemCode: stringFromJson(json['item_code']),
      name: stringFromJson(json['name']),
      qty: numFromJson(json['qty']),
      returnQty: numFromJson(json['return_qty']),
      netQty: numFromJson(json['net_qty']),
      total: numFromJson(json['total']),
      returnTotal: numFromJson(json['return_total']),
      netTotal: numFromJson(json['net_total']),
      unit: nullableStringFromJson(json['unit']),
    );

Map<String, dynamic> _$ItemSalesTotalModelToJson(
  ItemSalesTotalModel instance,
) => <String, dynamic>{
  'item_code': instance.itemCode,
  'name': instance.name,
  'unit': instance.unit,
  'qty': instance.qty,
  'return_qty': instance.returnQty,
  'net_qty': instance.netQty,
  'total': instance.total,
  'return_total': instance.returnTotal,
  'net_total': instance.netTotal,
};
