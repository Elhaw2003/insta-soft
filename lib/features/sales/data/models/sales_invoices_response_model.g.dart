// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sales_invoices_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SalesInvoicesResponseModel _$SalesInvoicesResponseModelFromJson(
  Map<String, dynamic> json,
) => SalesInvoicesResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => SalesInvoiceModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: SalesInvoicesMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
  totals: SalesInvoicesTotalsModel.fromJson(
    json['totals'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$SalesInvoicesResponseModelToJson(
  SalesInvoicesResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
  'totals': instance.totals.toJson(),
};

SalesInvoicesMetaModel _$SalesInvoicesMetaModelFromJson(
  Map<String, dynamic> json,
) => SalesInvoicesMetaModel(
  currentPage: intFromJson(json['current_page']),
  lastPage: intFromJson(json['last_page']),
  perPage: intFromJson(json['per_page']),
  total: intFromJson(json['total']),
);

Map<String, dynamic> _$SalesInvoicesMetaModelToJson(
  SalesInvoicesMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};

SalesInvoicesTotalsModel _$SalesInvoicesTotalsModelFromJson(
  Map<String, dynamic> json,
) => SalesInvoicesTotalsModel(
  beforeTotal: numFromJson(json['before_total']),
  discount: numFromJson(json['discount']),
  tax: numFromJson(json['tax']),
  total: numFromJson(json['total']),
);

Map<String, dynamic> _$SalesInvoicesTotalsModelToJson(
  SalesInvoicesTotalsModel instance,
) => <String, dynamic>{
  'before_total': instance.beforeTotal,
  'discount': instance.discount,
  'tax': instance.tax,
  'total': instance.total,
};
