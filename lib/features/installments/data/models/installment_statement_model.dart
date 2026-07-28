import 'package:json_annotation/json_annotation.dart';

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

  @JsonKey(name: 'contract_id', fromJson: _intFromJson)
  final int contractId;
  @JsonKey(name: 'customer_name', fromJson: _stringFromJson)
  final String customerName;
  @JsonKey(fromJson: _intFromJson)
  final int status;
  @JsonKey(name: 'status_label', fromJson: _stringFromJson)
  final String statusLabel;
  @JsonKey(name: 'final_amount', fromJson: _numFromJson)
  final num finalAmount;
  @JsonKey(name: 'down_payment', fromJson: _numFromJson)
  final num downPayment;
  @JsonKey(name: 'remaining_amount', fromJson: _numFromJson)
  final num remainingAmount;
  @JsonKey(name: 'paid_total', fromJson: _numFromJson)
  final num paidTotal;
  @JsonKey(name: 'balance_due', fromJson: _numFromJson)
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
