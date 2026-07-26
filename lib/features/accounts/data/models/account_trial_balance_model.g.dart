// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_trial_balance_model.dart';

AccountTrialBalanceModel _$AccountTrialBalanceModelFromJson(
  Map<String, dynamic> json,
) => AccountTrialBalanceModel(
  code: _stringFromJson(json['code']),
  name: _stringFromJson(json['name']),
  opening: AccountDebitCreditAmounts.fromJson(
    Map<String, dynamic>.from(json['opening'] as Map? ?? const {}),
  ),
  period: AccountDebitCreditAmounts.fromJson(
    Map<String, dynamic>.from(json['period'] as Map? ?? const {}),
  ),
  total: AccountDebitCreditAmounts.fromJson(
    Map<String, dynamic>.from(json['total'] as Map? ?? const {}),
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
  debit: _numFromJson(json['debit']),
  credit: _numFromJson(json['credit']),
);

Map<String, dynamic> _$AccountDebitCreditAmountsToJson(
  AccountDebitCreditAmounts instance,
) => <String, dynamic>{
  'debit': instance.debit,
  'credit': instance.credit,
};
