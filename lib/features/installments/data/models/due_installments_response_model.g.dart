// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'due_installments_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DueInstallmentsResponseModel _$DueInstallmentsResponseModelFromJson(
  Map<String, dynamic> json,
) => DueInstallmentsResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => DueInstallmentModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: DueInstallmentsMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
  totals: DueInstallmentsTotalsModel.fromJson(
    json['totals'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$DueInstallmentsResponseModelToJson(
  DueInstallmentsResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
  'totals': instance.totals.toJson(),
};

DueInstallmentsMetaModel _$DueInstallmentsMetaModelFromJson(
  Map<String, dynamic> json,
) => DueInstallmentsMetaModel(
  currentPage: intFromJson(json['current_page']),
  lastPage: intFromJson(json['last_page']),
  perPage: intFromJson(json['per_page']),
  total: intFromJson(json['total']),
);

Map<String, dynamic> _$DueInstallmentsMetaModelToJson(
  DueInstallmentsMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};

DueInstallmentsTotalsModel _$DueInstallmentsTotalsModelFromJson(
  Map<String, dynamic> json,
) => DueInstallmentsTotalsModel(
  installmentsCount: intFromJson(json['installments_count']),
  amountSum: numFromJson(json['amount_sum']),
  remainingSum: numFromJson(json['remaining_sum']),
);

Map<String, dynamic> _$DueInstallmentsTotalsModelToJson(
  DueInstallmentsTotalsModel instance,
) => <String, dynamic>{
  'installments_count': instance.installmentsCount,
  'amount_sum': instance.amountSum,
  'remaining_sum': instance.remainingSum,
};
