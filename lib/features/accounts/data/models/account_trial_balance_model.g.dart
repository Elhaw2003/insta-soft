// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_trial_balance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccountTrialBalanceModel _$AccountTrialBalanceModelFromJson(
  Map<String, dynamic> json,
) => AccountTrialBalanceModel(
  code: stringFromJson(json['code']),
  name: stringFromJson(json['name']),
  opening: AccountDebitCreditAmounts.fromJson(
    json['opening'] as Map<String, dynamic>,
  ),
  period: AccountDebitCreditAmounts.fromJson(
    json['period'] as Map<String, dynamic>,
  ),
  total: AccountDebitCreditAmounts.fromJson(
    json['total'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$AccountTrialBalanceModelToJson(
  AccountTrialBalanceModel instance,
) => <String, dynamic>{
  'code': instance.code,
  'name': instance.name,
  'opening': instance.opening.toJson(),
  'period': instance.period.toJson(),
  'total': instance.total.toJson(),
};

AccountDebitCreditAmounts _$AccountDebitCreditAmountsFromJson(
  Map<String, dynamic> json,
) => AccountDebitCreditAmounts(
  debit: numFromJson(json['debit']),
  credit: numFromJson(json['credit']),
);

Map<String, dynamic> _$AccountDebitCreditAmountsToJson(
  AccountDebitCreditAmounts instance,
) => <String, dynamic>{'debit': instance.debit, 'credit': instance.credit};
