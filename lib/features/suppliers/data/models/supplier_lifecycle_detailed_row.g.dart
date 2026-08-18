// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_lifecycle_detailed_row.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupplierLifecycleDetailedRow _$SupplierLifecycleDetailedRowFromJson(
  Map<String, dynamic> json,
) => SupplierLifecycleDetailedRow(
  date: stringFromJson(json['date']),
  type: stringFromJson(json['type']),
  invoiceNumber: stringFromJson(json['invoice_number']),
  accountName: stringFromJson(json['account_name']),
  itemCode: stringFromJson(json['item_code']),
  itemName: stringFromJson(json['item_name']),
  unit: stringFromJson(json['unit']),
  qty: numFromJson(json['qty']),
  price: numFromJson(json['price']),
  total: numFromJson(json['total']),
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
