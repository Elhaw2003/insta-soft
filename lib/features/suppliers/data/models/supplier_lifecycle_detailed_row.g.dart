// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_lifecycle_detailed_row.dart';

SupplierLifecycleDetailedRow _$SupplierLifecycleDetailedRowFromJson(
  Map<String, dynamic> json,
) => SupplierLifecycleDetailedRow(
  date: _stringFromJson(json['date']),
  type: _stringFromJson(json['type']),
  invoiceNumber: _stringFromJson(json['invoice_number']),
  accountName: _stringFromJson(json['account_name']),
  itemCode: _stringFromJson(json['item_code']),
  itemName: _stringFromJson(json['item_name']),
  unit: _stringFromJson(json['unit']),
  qty: _numFromJson(json['qty']),
  price: _numFromJson(json['price']),
  total: _numFromJson(json['total']),
);

Map<String, dynamic> _$SupplierLifecycleDetailedRowToJson(
  SupplierLifecycleDetailedRow instance,
) => <String, dynamic>{
  'date': instance.date,
  'type': instance.type,
  'invoice_number': instance.invoiceNumber,
  'account_name': instance.accountName,
  'item_code': instance.itemCode,
  'item_name': instance.itemName,
  'unit': instance.unit,
  'qty': instance.qty,
  'price': instance.price,
  'total': instance.total,
};
