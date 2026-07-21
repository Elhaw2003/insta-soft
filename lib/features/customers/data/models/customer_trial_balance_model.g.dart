// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_trial_balance_model.dart';

CustomerTrialBalanceModel _$CustomerTrialBalanceModelFromJson(
  Map<String, dynamic> json,
) => CustomerTrialBalanceModel(
  code: _stringFromJson(json['code']),
  name: _stringFromJson(json['name']),
  opening: DebitCreditAmounts.fromJson(
    Map<String, dynamic>.from(json['opening'] as Map? ?? const {}),
  ),
  period: DebitCreditAmounts.fromJson(
    Map<String, dynamic>.from(json['period'] as Map? ?? const {}),
  ),
  total: DebitCreditAmounts.fromJson(
    Map<String, dynamic>.from(json['total'] as Map? ?? const {}),
  ),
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
      debit: _numFromJson(json['debit']),
      credit: _numFromJson(json['credit']),
    );

Map<String, dynamic> _$DebitCreditAmountsToJson(DebitCreditAmounts instance) =>
    <String, dynamic>{
      'debit': instance.debit,
      'credit': instance.credit,
    };
