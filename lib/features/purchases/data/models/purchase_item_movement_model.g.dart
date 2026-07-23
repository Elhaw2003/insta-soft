// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_item_movement_model.dart';

PurchaseItemMovementModel _$PurchaseItemMovementModelFromJson(
  Map<String, dynamic> json,
) => PurchaseItemMovementModel(
  invoiceNumber: _stringFromJson(json['invoice_number']),
  itemName: _stringFromJson(json['item_name']),
  unit: _stringFromJson(json['unit']),
  qty: _numFromJson(json['qty']),
  price: _numFromJson(json['price']),
  total: _numFromJson(json['total']),
  date: _stringFromJson(json['date']),
);

Map<String, dynamic> _$PurchaseItemMovementModelToJson(
  PurchaseItemMovementModel instance,
) => <String, dynamic>{
  'invoice_number': instance.invoiceNumber,
  'item_name': instance.itemName,
  'unit': instance.unit,
  'qty': instance.qty,
  'price': instance.price,
  'total': instance.total,
  'date': instance.date,
};
