import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'supplier_trial_balance_model.g.dart';

@JsonSerializable(explicitToJson: true)
class SupplierTrialBalanceModel {
  const SupplierTrialBalanceModel({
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
  final SupplierDebitCreditAmounts opening;
  final SupplierDebitCreditAmounts period;
  final SupplierDebitCreditAmounts total;

  factory SupplierTrialBalanceModel.fromJson(Map<String, dynamic> json) =>
      _$SupplierTrialBalanceModelFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierTrialBalanceModelToJson(this);
}

@JsonSerializable()
class SupplierDebitCreditAmounts {
  const SupplierDebitCreditAmounts({required this.debit, required this.credit});

  @JsonKey(fromJson: numFromJson)
  final num debit;
  @JsonKey(fromJson: numFromJson)
  final num credit;

  factory SupplierDebitCreditAmounts.fromJson(Map<String, dynamic> json) =>
      _$SupplierDebitCreditAmountsFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierDebitCreditAmountsToJson(this);
}
