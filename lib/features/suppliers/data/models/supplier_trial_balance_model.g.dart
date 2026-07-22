// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_trial_balance_model.dart';

SupplierTrialBalanceModel _$SupplierTrialBalanceModelFromJson(
  Map<String, dynamic> json,
) => SupplierTrialBalanceModel(
  code: _stringFromJson(json['code']),
  name: _stringFromJson(json['name']),
  opening: SupplierDebitCreditAmounts.fromJson(
    Map<String, dynamic>.from(json['opening'] as Map? ?? const {}),
  ),
  period: SupplierDebitCreditAmounts.fromJson(
    Map<String, dynamic>.from(json['period'] as Map? ?? const {}),
  ),
  total: SupplierDebitCreditAmounts.fromJson(
    Map<String, dynamic>.from(json['total'] as Map? ?? const {}),
  ),
);

Map<String, dynamic> _$SupplierTrialBalanceModelToJson(
  SupplierTrialBalanceModel instance,
) => <String, dynamic>{
  'code': instance.code,
  'name': instance.name,
  'opening': instance.opening.toJson(),
  'period': instance.period.toJson(),
  'total': instance.total.toJson(),
};

SupplierDebitCreditAmounts _$SupplierDebitCreditAmountsFromJson(
  Map<String, dynamic> json,
) => SupplierDebitCreditAmounts(
  debit: _numFromJson(json['debit']),
  credit: _numFromJson(json['credit']),
);

Map<String, dynamic> _$SupplierDebitCreditAmountsToJson(
  SupplierDebitCreditAmounts instance,
) => <String, dynamic>{
  'debit': instance.debit,
  'credit': instance.credit,
};
