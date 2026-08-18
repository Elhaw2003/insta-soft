// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_movement_cost_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreMovementCostItemModel _$StoreMovementCostItemModelFromJson(
  Map<String, dynamic> json,
) => StoreMovementCostItemModel(
  itemCode: stringFromJson(json['item_code']),
  name: stringFromJson(json['name']),
  unit: stringFromJson(json['unit']),
  openingQty: numFromJson(json['opening_qty']),
  inQty: numFromJson(json['in_qty']),
  outQty: numFromJson(json['out_qty']),
  currentQty: numFromJson(json['current_qty']),
  openingCost: numFromJson(json['opening_cost']),
  inCost: numFromJson(json['in_cost']),
  outCost: numFromJson(json['out_cost']),
  currentCost: numFromJson(json['current_cost']),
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
