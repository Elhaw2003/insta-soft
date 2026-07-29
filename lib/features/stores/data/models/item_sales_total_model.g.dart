// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_sales_total_model.dart';

ItemSalesTotalModel _$ItemSalesTotalModelFromJson(Map<String, dynamic> json) =>
    ItemSalesTotalModel(
      itemCode: _stringFromJson(json['item_code']),
      name: _stringFromJson(json['name']),
      unit: _nullableStringFromJson(json['unit']),
      qty: _numFromJson(json['qty']),
      returnQty: _numFromJson(json['return_qty']),
      netQty: _numFromJson(json['net_qty']),
      total: _numFromJson(json['total']),
      returnTotal: _numFromJson(json['return_total']),
      netTotal: _numFromJson(json['net_total']),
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
