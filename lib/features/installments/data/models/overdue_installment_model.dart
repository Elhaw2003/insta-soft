import 'package:json_annotation/json_annotation.dart';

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

  @JsonKey(name: 'contract_id', fromJson: _intFromJson)
  final int contractId;
  @JsonKey(name: 'customer_name', fromJson: _stringFromJson)
  final String customerName;
  @JsonKey(name: 'installment_number', fromJson: _intFromJson)
  final int installmentNumber;
  @JsonKey(name: 'due_date', fromJson: _stringFromJson)
  final String dueDate;
  @JsonKey(fromJson: _numFromJson)
  final num amount;
  @JsonKey(name: 'remaining_amount', fromJson: _numFromJson)
  final num remainingAmount;
  @JsonKey(name: 'days_overdue', fromJson: _intFromJson)
  final int daysOverdue;

  factory OverdueInstallmentModel.fromJson(Map<String, dynamic> json) =>
      _$OverdueInstallmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$OverdueInstallmentModelToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

int _intFromJson(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
