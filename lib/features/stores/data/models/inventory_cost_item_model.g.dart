// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_cost_item_model.dart';

InventoryCostItemModel _$InventoryCostItemModelFromJson(
  Map<String, dynamic> json,
) => InventoryCostItemModel(
  itemCode: _stringFromJson(json['item_code']),
  name: _stringFromJson(json['name']),
  unit: _stringFromJson(json['unit']),
  qty: _numFromJson(json['qty']),
  unitCost: _numFromJson(json['unit_cost']),
  totalCost: _numFromJson(json['total_cost']),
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
