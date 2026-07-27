// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'due_installments_response_model.dart';

DueInstallmentsResponseModel _$DueInstallmentsResponseModelFromJson(
  Map<String, dynamic> json,
) => DueInstallmentsResponseModel(
  data: (json['data'] as List? ?? const [])
      .whereType<Map>()
      .map(
        (item) => DueInstallmentModel.fromJson(Map<String, dynamic>.from(item)),
      )
      .toList(),
  meta: DueInstallmentsMetaModel.fromJson(
    Map<String, dynamic>.from(json['meta'] as Map? ?? const {}),
  ),
  totals: DueInstallmentsTotalsModel.fromJson(
    Map<String, dynamic>.from(json['totals'] as Map? ?? const {}),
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
  currentPage: _intFromJson(json['current_page']),
  lastPage: _intFromJson(json['last_page']),
  perPage: _intFromJson(json['per_page']),
  total: _intFromJson(json['total']),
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
  installmentsCount: _intFromJson(json['installments_count']),
  amountSum: _numFromJson(json['amount_sum']),
  remainingSum: _numFromJson(json['remaining_sum']),
);

Map<String, dynamic> _$DueInstallmentsTotalsModelToJson(
  DueInstallmentsTotalsModel instance,
) => <String, dynamic>{
  'installments_count': instance.installmentsCount,
  'amount_sum': instance.amountSum,
  'remaining_sum': instance.remainingSum,
};
