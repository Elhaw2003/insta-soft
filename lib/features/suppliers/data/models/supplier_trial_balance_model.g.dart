// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_trial_balance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupplierTrialBalanceModel _$SupplierTrialBalanceModelFromJson(
  Map<String, dynamic> json,
) => SupplierTrialBalanceModel(
  code: stringFromJson(json['code']),
  name: stringFromJson(json['name']),
  opening: SupplierDebitCreditAmounts.fromJson(
    json['opening'] as Map<String, dynamic>,
  ),
  period: SupplierDebitCreditAmounts.fromJson(
    json['period'] as Map<String, dynamic>,
  ),
  total: SupplierDebitCreditAmounts.fromJson(
    json['total'] as Map<String, dynamic>,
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
  debit: numFromJson(json['debit']),
  credit: numFromJson(json['credit']),
);

Map<String, dynamic> _$SupplierDebitCreditAmountsToJson(
  SupplierDebitCreditAmounts instance,
) => <String, dynamic>{'debit': instance.debit, 'credit': instance.credit};
