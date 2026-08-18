// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InventoryItemModel _$InventoryItemModelFromJson(Map<String, dynamic> json) =>
    InventoryItemModel(
      itemCode: stringFromJson(json['item_code']),
      name: stringFromJson(json['name']),
      unit: stringFromJson(json['unit']),
      qty: numFromJson(json['qty']),
    );

Map<String, dynamic> _$InventoryItemModelToJson(InventoryItemModel instance) =>
    <String, dynamic>{
      'item_code': instance.itemCode,
      'name': instance.name,
      'unit': instance.unit,
      'qty': instance.qty,
    };
