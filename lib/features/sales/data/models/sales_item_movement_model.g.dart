// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sales_item_movement_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SalesItemMovementModel _$SalesItemMovementModelFromJson(
  Map<String, dynamic> json,
) => SalesItemMovementModel(
  invoiceNumber: stringFromJson(json['invoice_number']),
  itemName: stringFromJson(json['item_name']),
  unit: stringFromJson(json['unit']),
  qty: numFromJson(json['qty']),
  price: numFromJson(json['price']),
  total: numFromJson(json['total']),
  date: stringFromJson(json['date']),
);

Map<String, dynamic> _$SalesItemMovementModelToJson(
  SalesItemMovementModel instance,
) => <String, dynamic>{
  'invoice_number': instance.invoiceNumber,
  'item_name': instance.itemName,
  'unit': instance.unit,
  'qty': instance.qty,
  'price': instance.price,
  'total': instance.total,
  'date': instance.date,
};
