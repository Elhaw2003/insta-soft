import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'overdue_installment_model.g.dart';

@JsonSerializable()
class OverdueInstallmentModel {
  const OverdueInstallmentModel({
    required this.contractId,
    required this.customerName,
    required this.installmentNumber,
    required this.dueDate,
    required this.amount,
    required this.remainingAmount,
    required this.daysOverdue,
  });

  @JsonKey(name: 'contract_id', fromJson: intFromJson)
  final int contractId;
  @JsonKey(name: 'customer_name', fromJson: stringFromJson)
  final String customerName;
  @JsonKey(name: 'installment_number', fromJson: intFromJson)
  final int installmentNumber;
  @JsonKey(name: 'due_date', fromJson: stringFromJson)
  final String dueDate;
  @JsonKey(fromJson: numFromJson)
  final num amount;
  @JsonKey(name: 'remaining_amount', fromJson: numFromJson)
  final num remainingAmount;
  @JsonKey(name: 'days_overdue', fromJson: intFromJson)
  final int daysOverdue;

  factory OverdueInstallmentModel.fromJson(Map<String, dynamic> json) =>
      _$OverdueInstallmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$OverdueInstallmentModelToJson(this);
}
