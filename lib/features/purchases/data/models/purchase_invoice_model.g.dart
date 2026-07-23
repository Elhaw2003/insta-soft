// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_invoice_model.dart';

PurchaseInvoiceModel _$PurchaseInvoiceModelFromJson(Map<String, dynamic> json) =>
    PurchaseInvoiceModel(
      invoiceNumber: _stringFromJson(json['invoice_number']),
      accountName: _stringFromJson(json['account_name']),
      date: _stringFromJson(json['date']),
      beforeTotal: _numFromJson(json['before_total']),
      discount: _numFromJson(json['discount']),
      tax: _numFromJson(json['tax']),
      total: _numFromJson(json['total']),
    );

Map<String, dynamic> _$PurchaseInvoiceModelToJson(
  PurchaseInvoiceModel instance,
) => <String, dynamic>{
  'invoice_number': instance.invoiceNumber,
  'account_name': instance.accountName,
  'date': instance.date,
  'before_total': instance.beforeTotal,
  'discount': instance.discount,
  'tax': instance.tax,
  'total': instance.total,
};
