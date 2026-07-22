// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sales_invoice_model.dart';

SalesInvoiceModel _$SalesInvoiceModelFromJson(Map<String, dynamic> json) =>
    SalesInvoiceModel(
      invoiceNumber: _stringFromJson(json['invoice_number']),
      accountName: _stringFromJson(json['account_name']),
      date: _stringFromJson(json['date']),
      beforeTotal: _numFromJson(json['before_total']),
      discount: _numFromJson(json['discount']),
      tax: _numFromJson(json['tax']),
      total: _numFromJson(json['total']),
    );

Map<String, dynamic> _$SalesInvoiceModelToJson(SalesInvoiceModel instance) =>
    <String, dynamic>{
      'invoice_number': instance.invoiceNumber,
      'account_name': instance.accountName,
      'date': instance.date,
      'before_total': instance.beforeTotal,
      'discount': instance.discount,
      'tax': instance.tax,
      'total': instance.total,
    };
