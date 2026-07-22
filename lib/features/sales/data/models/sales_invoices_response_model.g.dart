// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sales_invoices_response_model.dart';

SalesInvoicesResponseModel _$SalesInvoicesResponseModelFromJson(
  Map<String, dynamic> json,
) => SalesInvoicesResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => SalesInvoiceModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: SalesInvoicesMetaModel.fromJson(
    json['meta'] as Map<String, dynamic>,
  ),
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
) {
  final currentPage = _intFromJson(json['current_page']);
  final perPage = _intFromJson(json['per_page']);
  final total = _intFromJson(json['total']);
  var lastPage = _intFromJson(json['last_page']);
  if (lastPage <= 0) {
    lastPage = perPage <= 0 ? 1 : ((total + perPage - 1) ~/ perPage);
    if (lastPage < 1) lastPage = 1;
  }

  return SalesInvoicesMetaModel(
    currentPage: currentPage,
    lastPage: lastPage,
    perPage: perPage,
    total: total,
  );
}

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
  beforeTotal: _numFromJson(json['before_total']),
  discount: _numFromJson(json['discount']),
  tax: _numFromJson(json['tax']),
  total: _numFromJson(json['total']),
);

Map<String, dynamic> _$SalesInvoicesTotalsModelToJson(
  SalesInvoicesTotalsModel instance,
) => <String, dynamic>{
  'before_total': instance.beforeTotal,
  'discount': instance.discount,
  'tax': instance.tax,
  'total': instance.total,
};
