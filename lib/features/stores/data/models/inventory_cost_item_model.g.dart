// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_cost_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InventoryCostItemModel _$InventoryCostItemModelFromJson(
  Map<String, dynamic> json,
) => InventoryCostItemModel(
  itemCode: stringFromJson(json['item_code']),
  name: stringFromJson(json['name']),
  unit: stringFromJson(json['unit']),
  qty: numFromJson(json['qty']),
  unitCost: numFromJson(json['unit_cost']),
  totalCost: numFromJson(json['total_cost']),
);

Map<String, dynamic> _$InventoryCostItemModelToJson(
  InventoryCostItemModel instance,
) => <String, dynamic>{
  'item_code': instance.itemCode,
  'name': instance.name,
  'unit': instance.unit,
  'qty': instance.qty,
  'unit_cost': instance.unitCost,
  'total_cost': instance.totalCost,
};
