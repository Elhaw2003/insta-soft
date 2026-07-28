// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_item_model.dart';

InventoryItemModel _$InventoryItemModelFromJson(Map<String, dynamic> json) =>
    InventoryItemModel(
      itemCode: _stringFromJson(json['item_code']),
      name: _stringFromJson(json['name']),
      unit: _stringFromJson(json['unit']),
      qty: _numFromJson(json['qty']),
    );

Map<String, dynamic> _$InventoryItemModelToJson(InventoryItemModel instance) =>
    <String, dynamic>{
      'item_code': instance.itemCode,
      'name': instance.name,
      'unit': instance.unit,
      'qty': instance.qty,
    };
