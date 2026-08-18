import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'installment_statement_model.g.dart';

@JsonSerializable()
class InstallmentStatementModel {
  const InstallmentStatementModel({
    required this.contractId,
    required this.customerName,
    required this.status,
    required this.statusLabel,
    required this.finalAmount,
    required this.downPayment,
    required this.remainingAmount,
    required this.paidTotal,
    required this.balanceDue,
  });

  @JsonKey(name: 'contract_id', fromJson: intFromJson)
  final int contractId;
  @JsonKey(name: 'customer_name', fromJson: stringFromJson)
  final String customerName;
  @JsonKey(fromJson: intFromJson)
  final int status;
  @JsonKey(name: 'status_label', fromJson: stringFromJson)
  final String statusLabel;
  @JsonKey(name: 'final_amount', fromJson: numFromJson)
  final num finalAmount;
  @JsonKey(name: 'down_payment', fromJson: numFromJson)
  final num downPayment;
  @JsonKey(name: 'remaining_amount', fromJson: numFromJson)
  final num remainingAmount;
  @JsonKey(name: 'paid_total', fromJson: numFromJson)
  final num paidTotal;
  @JsonKey(name: 'balance_due', fromJson: numFromJson)
  final num balanceDue;

  double get progress {
    if (remainingAmount <= 0) return 0;
    final value = paidTotal / remainingAmount;
    if (value < 0) return 0;
    if (value > 1) return 1;
    return value.toDouble();
  }

  factory InstallmentStatementModel.fromJson(Map<String, dynamic> json) =>
      _$InstallmentStatementModelFromJson(json);

  Map<String, dynamic> toJson() => _$InstallmentStatementModelToJson(this);
}
