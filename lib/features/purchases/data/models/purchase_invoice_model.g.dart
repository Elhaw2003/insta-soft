// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_invoice_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PurchaseInvoiceModel _$PurchaseInvoiceModelFromJson(
  Map<String, dynamic> json,
) => PurchaseInvoiceModel(
  invoiceNumber: stringFromJson(json['invoice_number']),
  accountName: stringFromJson(json['account_name']),
  date: stringFromJson(json['date']),
  beforeTotal: numFromJson(json['before_total']),
  discount: numFromJson(json['discount']),
  tax: numFromJson(json['tax']),
  total: numFromJson(json['total']),
  items: json['items'] == null ? const [] : _itemsFromJson(json['items']),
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
  'items': instance.items.map((e) => e.toJson()).toList(),
};

PurchaseInvoiceItemModel _$PurchaseInvoiceItemModelFromJson(
  Map<String, dynamic> json,
) => PurchaseInvoiceItemModel(
  name: stringFromJson(json['name']),
  qty: numFromJson(json['qty']),
  price: numFromJson(json['price']),
);

Map<String, dynamic> _$PurchaseInvoiceItemModelToJson(
  PurchaseInvoiceItemModel instance,
) => <String, dynamic>{
  'name': instance.name,
  'qty': instance.qty,
  'price': instance.price,
};
