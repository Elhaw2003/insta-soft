// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_lifecycle_detailed_row.dart';

CustomerLifecycleDetailedRow _$CustomerLifecycleDetailedRowFromJson(
  Map<String, dynamic> json,
) => CustomerLifecycleDetailedRow(
  date: _stringFromJson(json['date']),
  type: _stringFromJson(json['type']),
  invoiceNumber: _stringFromJson(json['invoice_number']),
  customerName: _stringFromJson(json['customer_name']),
  itemCode: _stringFromJson(json['item_code']),
  itemName: _stringFromJson(json['item_name']),
  unit: _stringFromJson(json['unit']),
  qty: _numFromJson(json['qty']),
  price: _numFromJson(json['price']),
  total: _numFromJson(json['total']),
  invoiceTotal: _numFromJson(json['invoice_total']),
  invoicePaid: _numFromJson(json['invoice_paid']),
  invoiceResidual: _numFromJson(json['invoice_residual']),
  paymentType: _stringFromJson(json['payment_type']),
  stockBalanceAfter: _nullableNumFromJson(json['stock_balance_after']),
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
