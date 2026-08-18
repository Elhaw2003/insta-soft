// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sales_invoice_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SalesInvoiceModel _$SalesInvoiceModelFromJson(Map<String, dynamic> json) =>
    SalesInvoiceModel(
      invoiceNumber: stringFromJson(json['invoice_number']),
      accountName: stringFromJson(json['account_name']),
      date: stringFromJson(json['date']),
      beforeTotal: numFromJson(json['before_total']),
      discount: numFromJson(json['discount']),
      tax: numFromJson(json['tax']),
      total: numFromJson(json['total']),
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
