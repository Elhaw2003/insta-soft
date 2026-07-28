// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'installment_profit_response_model.dart';

InstallmentProfitResponseModel _$InstallmentProfitResponseModelFromJson(
  Map<String, dynamic> json,
) => InstallmentProfitResponseModel(
  data: (json['data'] as List? ?? const [])
      .whereType<Map>()
      .map(
        (item) =>
            InstallmentProfitModel.fromJson(Map<String, dynamic>.from(item)),
      )
      .toList(),
  meta: InstallmentProfitMetaModel.fromJson(
    Map<String, dynamic>.from(json['meta'] as Map? ?? const {}),
  ),
  totals: InstallmentProfitTotalsModel.fromJson(
    Map<String, dynamic>.from(json['totals'] as Map? ?? const {}),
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
  currentPage: _intFromJson(json['current_page']),
  lastPage: _intFromJson(json['last_page']),
  perPage: _intFromJson(json['per_page']),
  total: _intFromJson(json['total']),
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
) => InstallmentProfitTotalsModel(
  profitSum: _numFromJson(json['profit_sum']),
);

Map<String, dynamic> _$InstallmentProfitTotalsModelToJson(
  InstallmentProfitTotalsModel instance,
) => <String, dynamic>{'profit_sum': instance.profitSum};
