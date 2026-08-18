// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_invoices_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PurchaseInvoicesResponseModel _$PurchaseInvoicesResponseModelFromJson(
  Map<String, dynamic> json,
) => PurchaseInvoicesResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => PurchaseInvoiceModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: PurchaseInvoicesMetaModel.fromJson(
    json['meta'] as Map<String, dynamic>,
  ),
  totals: PurchaseInvoicesTotalsModel.fromJson(
    json['totals'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$PurchaseInvoicesResponseModelToJson(
  PurchaseInvoicesResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
  'totals': instance.totals.toJson(),
};

PurchaseInvoicesMetaModel _$PurchaseInvoicesMetaModelFromJson(
  Map<String, dynamic> json,
) => PurchaseInvoicesMetaModel(
  currentPage: intFromJson(json['current_page']),
  lastPage: intFromJson(json['last_page']),
  perPage: intFromJson(json['per_page']),
  total: intFromJson(json['total']),
);

Map<String, dynamic> _$PurchaseInvoicesMetaModelToJson(
  PurchaseInvoicesMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};

PurchaseInvoicesTotalsModel _$PurchaseInvoicesTotalsModelFromJson(
  Map<String, dynamic> json,
) => PurchaseInvoicesTotalsModel(
  beforeTotal: numFromJson(json['before_total']),
  discount: numFromJson(json['discount']),
  tax: numFromJson(json['tax']),
  total: numFromJson(json['total']),
);

Map<String, dynamic> _$PurchaseInvoicesTotalsModelToJson(
  PurchaseInvoicesTotalsModel instance,
) => <String, dynamic>{
  'before_total': instance.beforeTotal,
  'discount': instance.discount,
  'tax': instance.tax,
  'total': instance.total,
};
