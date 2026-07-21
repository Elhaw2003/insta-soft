import 'package:json_annotation/json_annotation.dart';

part 'customer_trial_balance_model.g.dart';

@JsonSerializable(explicitToJson: true)
class CustomerTrialBalanceModel {
  const CustomerTrialBalanceModel({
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
  final DebitCreditAmounts opening;
  final DebitCreditAmounts period;
  final DebitCreditAmounts total;

  factory CustomerTrialBalanceModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerTrialBalanceModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerTrialBalanceModelToJson(this);
}

@JsonSerializable()
class DebitCreditAmounts {
  const DebitCreditAmounts({
    required this.debit,
    required this.credit,
  });

  @JsonKey(fromJson: _numFromJson)
  final num debit;
  @JsonKey(fromJson: _numFromJson)
  final num credit;

  factory DebitCreditAmounts.fromJson(Map<String, dynamic> json) =>
      _$DebitCreditAmountsFromJson(json);

  Map<String, dynamic> toJson() => _$DebitCreditAmountsToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
