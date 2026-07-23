// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sales_session_detail_model.dart';

SalesSessionDetailResponseModel _$SalesSessionDetailResponseModelFromJson(
  Map<String, dynamic> json,
) => SalesSessionDetailResponseModel(
  data: SalesSessionDetailModel.fromJson(
    Map<String, dynamic>.from(json['data'] as Map? ?? const {}),
  ),
);

Map<String, dynamic> _$SalesSessionDetailResponseModelToJson(
  SalesSessionDetailResponseModel instance,
) => <String, dynamic>{'data': instance.data.toJson()};

SalesSessionDetailModel _$SalesSessionDetailModelFromJson(
  Map<String, dynamic> json,
) => SalesSessionDetailModel(
  session: SalesSessionModel.fromJson(
    Map<String, dynamic>.from(json['session'] as Map? ?? const {}),
  ),
  treasuries: (json['treasuries'] as List<dynamic>? ?? [])
      .map((e) => SalesSessionTreasuryModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  invoices: (json['invoices'] as List<dynamic>? ?? [])
      .map((e) => SalesSessionInvoiceModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  items: (json['items'] as List<dynamic>? ?? [])
      .map((e) => SalesSessionItemModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  totals: SalesSessionDetailTotalsModel.fromJson(
    Map<String, dynamic>.from(json['totals'] as Map? ?? const {}),
  ),
);

Map<String, dynamic> _$SalesSessionDetailModelToJson(
  SalesSessionDetailModel instance,
) => <String, dynamic>{
  'session': instance.session.toJson(),
  'treasuries': instance.treasuries.map((e) => e.toJson()).toList(),
  'invoices': instance.invoices.map((e) => e.toJson()).toList(),
  'items': instance.items.map((e) => e.toJson()).toList(),
  'totals': instance.totals.toJson(),
};

SalesSessionTreasuryModel _$SalesSessionTreasuryModelFromJson(
  Map<String, dynamic> json,
) => SalesSessionTreasuryModel(
  name: _stringFromJson(json['name']),
  income: _numFromJson(json['income']),
);

Map<String, dynamic> _$SalesSessionTreasuryModelToJson(
  SalesSessionTreasuryModel instance,
) => <String, dynamic>{
  'name': instance.name,
  'income': instance.income,
};

SalesSessionInvoiceModel _$SalesSessionInvoiceModelFromJson(
  Map<String, dynamic> json,
) => SalesSessionInvoiceModel(
  invoiceNumber: _stringFromJson(json['invoice_number']),
  note: _stringFromJson(json['note']),
  count: _intFromJson(json['count']),
  total: _numFromJson(json['total']),
);

Map<String, dynamic> _$SalesSessionInvoiceModelToJson(
  SalesSessionInvoiceModel instance,
) => <String, dynamic>{
  'invoice_number': instance.invoiceNumber,
  'note': instance.note,
  'count': instance.count,
  'total': instance.total,
};

SalesSessionItemModel _$SalesSessionItemModelFromJson(
  Map<String, dynamic> json,
) => SalesSessionItemModel(
  name: _stringFromJson(json['name']),
  qty: _numFromJson(json['qty']),
  total: _numFromJson(json['total']),
);

Map<String, dynamic> _$SalesSessionItemModelToJson(
  SalesSessionItemModel instance,
) => <String, dynamic>{
  'name': instance.name,
  'qty': instance.qty,
  'total': instance.total,
};

SalesSessionDetailTotalsModel _$SalesSessionDetailTotalsModelFromJson(
  Map<String, dynamic> json,
) => SalesSessionDetailTotalsModel(
  invoicesCount: _intFromJson(json['invoices_count']),
  sales: _numFromJson(json['sales']),
);

Map<String, dynamic> _$SalesSessionDetailTotalsModelToJson(
  SalesSessionDetailTotalsModel instance,
) => <String, dynamic>{
  'invoices_count': instance.invoicesCount,
  'sales': instance.sales,
};
