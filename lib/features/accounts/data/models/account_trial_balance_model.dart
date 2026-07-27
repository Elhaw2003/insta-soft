import 'package:json_annotation/json_annotation.dart';

part 'account_trial_balance_model.g.dart';

@JsonSerializable(explicitToJson: true)
class AccountTrialBalanceModel {
  const AccountTrialBalanceModel({
    required this.code,
    required this.name,
    required this.opening,
    required this.period,
    required this.total,
  });

  @JsonKey(fromJson: _stringFromJson)
  final String code;
  @JsonKey(fromJson: _stringFromJson)
  final String name;
  final AccountDebitCreditAmounts opening;
  final AccountDebitCreditAmounts period;
  final AccountDebitCreditAmounts total;

  factory AccountTrialBalanceModel.fromJson(Map<String, dynamic> json) =>
      _$AccountTrialBalanceModelFromJson(json);

  Map<String, dynamic> toJson() => _$AccountTrialBalanceModelToJson(this);
}

@JsonSerializable()
class AccountDebitCreditAmounts {
  const AccountDebitCreditAmounts({
    required this.debit,
    required this.credit,
  });

  @JsonKey(fromJson: _numFromJson)
  final num debit;
  @JsonKey(fromJson: _numFromJson)
  final num credit;

  factory AccountDebitCreditAmounts.fromJson(Map<String, dynamic> json) =>
      _$AccountDebitCreditAmountsFromJson(json);

  Map<String, dynamic> toJson() => _$AccountDebitCreditAmountsToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
