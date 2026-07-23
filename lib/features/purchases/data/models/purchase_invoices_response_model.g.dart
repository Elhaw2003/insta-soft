// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_invoices_response_model.dart';

PurchaseInvoicesResponseModel _$PurchaseInvoicesResponseModelFromJson(
  Map<String, dynamic> json,
) => PurchaseInvoicesResponseModel(
  data: (json['data'] as List<dynamic>? ?? [])
      .map((e) => PurchaseInvoiceModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: PurchaseInvoicesMetaModel.fromJson(
    Map<String, dynamic>.from(json['meta'] as Map? ?? const {}),
  ),
  totals: PurchaseInvoicesTotalsModel.fromJson(
    Map<String, dynamic>.from(json['totals'] as Map? ?? const {}),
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
) {
  final currentPage = _intFromJson(json['current_page']);
  final perPage = _intFromJson(json['per_page']);
  final total = _intFromJson(json['total']);
  var lastPage = _intFromJson(json['last_page']);
  if (lastPage <= 0) {
    lastPage = perPage <= 0 ? 1 : ((total + perPage - 1) ~/ perPage);
    if (lastPage < 1) lastPage = 1;
  }

  return PurchaseInvoicesMetaModel(
    currentPage: currentPage,
    lastPage: lastPage,
    perPage: perPage,
    total: total,
  );
}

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
  beforeTotal: _numFromJson(json['before_total']),
  discount: _numFromJson(json['discount']),
  tax: _numFromJson(json['tax']),
  total: _numFromJson(json['total']),
);

Map<String, dynamic> _$PurchaseInvoicesTotalsModelToJson(
  PurchaseInvoicesTotalsModel instance,
) => <String, dynamic>{
  'before_total': instance.beforeTotal,
  'discount': instance.discount,
  'tax': instance.tax,
  'total': instance.total,
};
