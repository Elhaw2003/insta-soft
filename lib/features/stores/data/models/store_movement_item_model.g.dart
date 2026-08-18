// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_movement_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreMovementItemModel _$StoreMovementItemModelFromJson(
  Map<String, dynamic> json,
) => StoreMovementItemModel(
  itemCode: stringFromJson(json['item_code']),
  name: stringFromJson(json['name']),
  unit: stringFromJson(json['unit']),
  openingQty: numFromJson(json['opening_qty']),
  inQty: numFromJson(json['in_qty']),
  outQty: numFromJson(json['out_qty']),
  currentQty: numFromJson(json['current_qty']),
);

Map<String, dynamic> _$StoreMovementItemModelToJson(
  StoreMovementItemModel instance,
) => <String, dynamic>{
  'item_code': instance.itemCode,
  'name': instance.name,
  'unit': instance.unit,
  'opening_qty': instance.openingQty,
  'in_qty': instance.inQty,
  'out_qty': instance.outQty,
  'current_qty': instance.currentQty,
};
