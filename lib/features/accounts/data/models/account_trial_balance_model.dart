import 'package:insta_soft_app/core/helpers/json_helpers.dart';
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

  @JsonKey(fromJson: stringFromJson)
  final String code;
  @JsonKey(fromJson: stringFromJson)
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
  const AccountDebitCreditAmounts({required this.debit, required this.credit});

  @JsonKey(fromJson: numFromJson)
  final num debit;
  @JsonKey(fromJson: numFromJson)
  final num credit;

  factory AccountDebitCreditAmounts.fromJson(Map<String, dynamic> json) =>
      _$AccountDebitCreditAmountsFromJson(json);

  Map<String, dynamic> toJson() => _$AccountDebitCreditAmountsToJson(this);
}
