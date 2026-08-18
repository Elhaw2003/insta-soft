// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_lifecycle_detailed_row.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerLifecycleDetailedRow _$CustomerLifecycleDetailedRowFromJson(
  Map<String, dynamic> json,
) => CustomerLifecycleDetailedRow(
  date: stringFromJson(json['date']),
  type: stringFromJson(json['type']),
  invoiceNumber: stringFromJson(json['invoice_number']),
  customerName: stringFromJson(json['customer_name']),
  itemCode: stringFromJson(json['item_code']),
  itemName: stringFromJson(json['item_name']),
  unit: stringFromJson(json['unit']),
  qty: numFromJson(json['qty']),
  price: numFromJson(json['price']),
  total: numFromJson(json['total']),
  invoiceTotal: numFromJson(json['invoice_total']),
  invoicePaid: numFromJson(json['invoice_paid']),
  invoiceResidual: numFromJson(json['invoice_residual']),
  paymentType: stringFromJson(json['payment_type']),
  stockBalanceAfter: nullableNumFromJson(json['stock_balance_after']),
);

Map<String, dynamic> _$CustomerLifecycleDetailedRowToJson(
  CustomerLifecycleDetailedRow instance,
) => <String, dynamic>{
  'date': instance.date,
  'type': instance.type,
  'invoice_number': instance.invoiceNumber,
  'customer_name': instance.customerName,
  'item_code': instance.itemCode,
  'item_name': instance.itemName,
  'unit': instance.unit,
  'qty': instance.qty,
  'price': instance.price,
  'total': instance.total,
  'invoice_total': instance.invoiceTotal,
  'invoice_paid': instance.invoicePaid,
  'invoice_residual': instance.invoiceResidual,
  'payment_type': instance.paymentType,
  'stock_balance_after': instance.stockBalanceAfter,
};
