// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'installment_profit_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InstallmentProfitResponseModel _$InstallmentProfitResponseModelFromJson(
  Map<String, dynamic> json,
) => InstallmentProfitResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => InstallmentProfitModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: InstallmentProfitMetaModel.fromJson(
    json['meta'] as Map<String, dynamic>,
  ),
  totals: InstallmentProfitTotalsModel.fromJson(
    json['totals'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$InstallmentProfitResponseModelToJson(
  InstallmentProfitResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
  'totals': instance.totals.toJson(),
};

InstallmentProfitMetaModel _$InstallmentProfitMetaModelFromJson(
  Map<String, dynamic> json,
) => InstallmentProfitMetaModel(
  currentPage: intFromJson(json['current_page']),
  lastPage: intFromJson(json['last_page']),
  perPage: intFromJson(json['per_page']),
  total: intFromJson(json['total']),
);

Map<String, dynamic> _$InstallmentProfitMetaModelToJson(
  InstallmentProfitMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};

InstallmentProfitTotalsModel _$InstallmentProfitTotalsModelFromJson(
  Map<String, dynamic> json,
) => InstallmentProfitTotalsModel(profitSum: numFromJson(json['profit_sum']));

Map<String, dynamic> _$InstallmentProfitTotalsModelToJson(
  InstallmentProfitTotalsModel instance,
) => <String, dynamic>{'profit_sum': instance.profitSum};
