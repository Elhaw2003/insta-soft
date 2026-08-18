import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'due_installment_model.g.dart';

@JsonSerializable()
class DueInstallmentModel {
  const DueInstallmentModel({
    required this.contractId,
    required this.customerName,
    required this.installmentNumber,
    required this.dueDate,
    required this.amount,
    required this.remaining,
    required this.status,
    required this.statusLabel,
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
  @JsonKey(fromJson: numFromJson)
  final num remaining;
  @JsonKey(fromJson: intFromJson)
  final int status;
  @JsonKey(name: 'status_label', fromJson: stringFromJson)
  final String statusLabel;

  num get paidAmount {
    final paid = amount - remaining;
    if (paid < 0) return 0;
    if (paid > amount) return amount;
    return paid;
  }

  double get progress {
    if (amount <= 0) return 0;
    final value = paidAmount / amount;
    if (value < 0) return 0;
    if (value > 1) return 1;
    return value.toDouble();
  }

  factory DueInstallmentModel.fromJson(Map<String, dynamic> json) =>
      _$DueInstallmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$DueInstallmentModelToJson(this);
}
