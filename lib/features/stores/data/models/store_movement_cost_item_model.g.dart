// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_movement_cost_item_model.dart';

StoreMovementCostItemModel _$StoreMovementCostItemModelFromJson(
  Map<String, dynamic> json,
) => StoreMovementCostItemModel(
  itemCode: _stringFromJson(json['item_code']),
  name: _stringFromJson(json['name']),
  unit: _stringFromJson(json['unit']),
  openingQty: _numFromJson(json['opening_qty']),
  inQty: _numFromJson(json['in_qty']),
  outQty: _numFromJson(json['out_qty']),
  currentQty: _numFromJson(json['current_qty']),
  openingCost: _numFromJson(json['opening_cost']),
  inCost: _numFromJson(json['in_cost']),
  outCost: _numFromJson(json['out_cost']),
  currentCost: _numFromJson(json['current_cost']),
);

Map<String, dynamic> _$StoreMovementCostItemModelToJson(
  StoreMovementCostItemModel instance,
) => <String, dynamic>{
  'item_code': instance.itemCode,
  'name': instance.name,
  'unit': instance.unit,
  'opening_qty': instance.openingQty,
  'in_qty': instance.inQty,
  'out_qty': instance.outQty,
  'current_qty': instance.currentQty,
  'opening_cost': instance.openingCost,
  'in_cost': instance.inCost,
  'out_cost': instance.outCost,
  'current_cost': instance.currentCost,
};
