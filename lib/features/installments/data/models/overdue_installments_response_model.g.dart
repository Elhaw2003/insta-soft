// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overdue_installments_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OverdueInstallmentsResponseModel _$OverdueInstallmentsResponseModelFromJson(
  Map<String, dynamic> json,
) => OverdueInstallmentsResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => OverdueInstallmentModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: OverdueInstallmentsMetaModel.fromJson(
    json['meta'] as Map<String, dynamic>,
  ),
  totals: OverdueInstallmentsTotalsModel.fromJson(
    json['totals'] as Map<String, dynamic>,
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
  currentPage: intFromJson(json['current_page']),
  lastPage: intFromJson(json['last_page']),
  perPage: intFromJson(json['per_page']),
  total: intFromJson(json['total']),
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
  installmentsCount: intFromJson(json['installments_count']),
  totalAmount: numFromJson(json['total_amount']),
  totalRemaining: numFromJson(json['total_remaining']),
);

Map<String, dynamic> _$OverdueInstallmentsTotalsModelToJson(
  OverdueInstallmentsTotalsModel instance,
) => <String, dynamic>{
  'installments_count': instance.installmentsCount,
  'total_amount': instance.totalAmount,
  'total_remaining': instance.totalRemaining,
};
