// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overdue_installments_response_model.dart';

OverdueInstallmentsResponseModel _$OverdueInstallmentsResponseModelFromJson(
  Map<String, dynamic> json,
) => OverdueInstallmentsResponseModel(
  data: (json['data'] as List? ?? const [])
      .whereType<Map>()
      .map(
        (item) => OverdueInstallmentModel.fromJson(
          Map<String, dynamic>.from(item),
        ),
      )
      .toList(),
  meta: OverdueInstallmentsMetaModel.fromJson(
    Map<String, dynamic>.from(json['meta'] as Map? ?? const {}),
  ),
  totals: OverdueInstallmentsTotalsModel.fromJson(
    Map<String, dynamic>.from(json['totals'] as Map? ?? const {}),
  ),
);

Map<String, dynamic> _$OverdueInstallmentsResponseModelToJson(
  OverdueInstallmentsResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
  'totals': instance.totals.toJson(),
};

OverdueInstallmentsMetaModel _$OverdueInstallmentsMetaModelFromJson(
  Map<String, dynamic> json,
) => OverdueInstallmentsMetaModel(
  currentPage: _intFromJson(json['current_page']),
  lastPage: _intFromJson(json['last_page']),
  perPage: _intFromJson(json['per_page']),
  total: _intFromJson(json['total']),
);

Map<String, dynamic> _$OverdueInstallmentsMetaModelToJson(
  OverdueInstallmentsMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};

OverdueInstallmentsTotalsModel _$OverdueInstallmentsTotalsModelFromJson(
  Map<String, dynamic> json,
) => OverdueInstallmentsTotalsModel(
  installmentsCount: _intFromJson(json['installments_count']),
  totalAmount: _numFromJson(json['total_amount']),
  totalRemaining: _numFromJson(json['total_remaining']),
);

Map<String, dynamic> _$OverdueInstallmentsTotalsModelToJson(
  OverdueInstallmentsTotalsModel instance,
) => <String, dynamic>{
  'installments_count': instance.installmentsCount,
  'total_amount': instance.totalAmount,
  'total_remaining': instance.totalRemaining,
};
