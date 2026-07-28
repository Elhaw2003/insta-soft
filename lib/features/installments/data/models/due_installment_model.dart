import 'package:json_annotation/json_annotation.dart';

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
  @JsonKey(fromJson: _numFromJson)
  final num remaining;
  @JsonKey(fromJson: _intFromJson)
  final int status;
  @JsonKey(name: 'status_label', fromJson: _stringFromJson)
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
