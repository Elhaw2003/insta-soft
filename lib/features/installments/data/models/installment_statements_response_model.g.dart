// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'installment_statements_response_model.dart';

InstallmentStatementsResponseModel _$InstallmentStatementsResponseModelFromJson(
  Map<String, dynamic> json,
) => InstallmentStatementsResponseModel(
  data: (json['data'] as List? ?? const [])
      .whereType<Map>()
      .map(
        (item) => InstallmentStatementModel.fromJson(
          Map<String, dynamic>.from(item),
        ),
      )
      .toList(),
  meta: InstallmentStatementsMetaModel.fromJson(
    Map<String, dynamic>.from(json['meta'] as Map? ?? const {}),
  ),
  totals: InstallmentStatementsTotalsModel.fromJson(
    Map<String, dynamic>.from(json['totals'] as Map? ?? const {}),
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
  currentPage: _intFromJson(json['current_page']),
  lastPage: _intFromJson(json['last_page']),
  perPage: _intFromJson(json['per_page']),
  total: _intFromJson(json['total']),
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
  contractsCount: _intFromJson(json['contracts_count']),
  finalAmountSum: _numFromJson(json['final_amount_sum']),
  paidTotalSum: _numFromJson(json['paid_total_sum']),
  balanceDueSum: _numFromJson(json['balance_due_sum']),
);

Map<String, dynamic> _$InstallmentStatementsTotalsModelToJson(
  InstallmentStatementsTotalsModel instance,
) => <String, dynamic>{
  'contracts_count': instance.contractsCount,
  'final_amount_sum': instance.finalAmountSum,
  'paid_total_sum': instance.paidTotalSum,
  'balance_due_sum': instance.balanceDueSum,
};
