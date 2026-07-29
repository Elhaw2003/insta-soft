// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_movement_item_model.dart';

StoreMovementItemModel _$StoreMovementItemModelFromJson(
  Map<String, dynamic> json,
) => StoreMovementItemModel(
  itemCode: _stringFromJson(json['item_code']),
  name: _stringFromJson(json['name']),
  unit: _stringFromJson(json['unit']),
  openingQty: _numFromJson(json['opening_qty']),
  inQty: _numFromJson(json['in_qty']),
  outQty: _numFromJson(json['out_qty']),
  currentQty: _numFromJson(json['current_qty']),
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
