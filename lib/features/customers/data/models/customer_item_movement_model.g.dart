// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_item_movement_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerItemMovementModel _$CustomerItemMovementModelFromJson(
  Map<String, dynamic> json,
) => CustomerItemMovementModel(
  date: stringFromJson(json['date']),
  statement: stringFromJson(json['statement']),
  docNumber: stringFromJson(json['doc_number']),
  itemCode: stringFromJson(json['item_code']),
  itemName: stringFromJson(json['item_name']),
  inQty: numFromJson(json['in_qty']),
  outQty: numFromJson(json['out_qty']),
  price: numFromJson(json['price']),
  total: numFromJson(json['total']),
  runningBalance: numFromJson(json['running_balance']),
);

Map<String, dynamic> _$CustomerItemMovementModelToJson(
  CustomerItemMovementModel instance,
) => <String, dynamic>{
  'date': instance.date,
  'statement': instance.statement,
  'doc_number': instance.docNumber,
  'item_code': instance.itemCode,
  'item_name': instance.itemName,
  'in_qty': instance.inQty,
  'out_qty': instance.outQty,
  'price': instance.price,
  'total': instance.total,
  'running_balance': instance.runningBalance,
};
