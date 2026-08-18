// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'installment_statements_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InstallmentStatementsResponseModel _$InstallmentStatementsResponseModelFromJson(
  Map<String, dynamic> json,
) => InstallmentStatementsResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => InstallmentStatementModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: InstallmentStatementsMetaModel.fromJson(
    json['meta'] as Map<String, dynamic>,
  ),
  totals: InstallmentStatementsTotalsModel.fromJson(
    json['totals'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$InstallmentStatementsResponseModelToJson(
  InstallmentStatementsResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
  'totals': instance.totals.toJson(),
};

InstallmentStatementsMetaModel _$InstallmentStatementsMetaModelFromJson(
  Map<String, dynamic> json,
) => InstallmentStatementsMetaModel(
  currentPage: intFromJson(json['current_page']),
  lastPage: intFromJson(json['last_page']),
  perPage: intFromJson(json['per_page']),
  total: intFromJson(json['total']),
);

Map<String, dynamic> _$InstallmentStatementsMetaModelToJson(
  InstallmentStatementsMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};

InstallmentStatementsTotalsModel _$InstallmentStatementsTotalsModelFromJson(
  Map<String, dynamic> json,
) => InstallmentStatementsTotalsModel(
  contractsCount: intFromJson(json['contracts_count']),
  finalAmountSum: numFromJson(json['final_amount_sum']),
  paidTotalSum: numFromJson(json['paid_total_sum']),
  balanceDueSum: numFromJson(json['balance_due_sum']),
);

Map<String, dynamic> _$InstallmentStatementsTotalsModelToJson(
  InstallmentStatementsTotalsModel instance,
) => <String, dynamic>{
  'contracts_count': instance.contractsCount,
  'final_amount_sum': instance.finalAmountSum,
  'paid_total_sum': instance.paidTotalSum,
  'balance_due_sum': instance.balanceDueSum,
};
