// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_trial_balance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerTrialBalanceModel _$CustomerTrialBalanceModelFromJson(
  Map<String, dynamic> json,
) => CustomerTrialBalanceModel(
  code: stringFromJson(json['code']),
  name: stringFromJson(json['name']),
  opening: DebitCreditAmounts.fromJson(json['opening'] as Map<String, dynamic>),
  period: DebitCreditAmounts.fromJson(json['period'] as Map<String, dynamic>),
  total: DebitCreditAmounts.fromJson(json['total'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CustomerTrialBalanceModelToJson(
  CustomerTrialBalanceModel instance,
) => <String, dynamic>{
  'code': instance.code,
  'name': instance.name,
  'opening': instance.opening.toJson(),
  'period': instance.period.toJson(),
  'total': instance.total.toJson(),
};

DebitCreditAmounts _$DebitCreditAmountsFromJson(Map<String, dynamic> json) =>
    DebitCreditAmounts(
      debit: numFromJson(json['debit']),
      credit: numFromJson(json['credit']),
    );

Map<String, dynamic> _$DebitCreditAmountsToJson(DebitCreditAmounts instance) =>
    <String, dynamic>{'debit': instance.debit, 'credit': instance.credit};
