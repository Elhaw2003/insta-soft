import 'package:json_annotation/json_annotation.dart';

part 'active_contract_model.g.dart';

@JsonSerializable()
class ActiveContractModel {
  const ActiveContractModel({
    required this.id,
    required this.invoiceNumber,
    required this.customerName,
    required this.guarantorName,
    required this.notes,
    required this.finalAmount,
    required this.downPayment,
    required this.paidTotal,
    required this.balanceDue,
    required this.interestType,
    required this.interestTypeLabel,
    required this.interestValue,
    required this.monthlyAmount,
    required this.months,
    required this.startDate,
    required this.endDate,
  });

  @JsonKey(fromJson: _intFromJson)
  final int id;
  @JsonKey(name: 'invoice_number', fromJson: _stringFromJson)
  final String invoiceNumber;
  @JsonKey(name: 'customer_name', fromJson: _stringFromJson)
  final String customerName;
  @JsonKey(name: 'guarantor_name', fromJson: _stringFromJson)
  final String guarantorName;
  @JsonKey(fromJson: _stringFromJson)
  final String notes;
  @JsonKey(name: 'final_amount', fromJson: _numFromJson)
  final num finalAmount;
  @JsonKey(name: 'down_payment', fromJson: _numFromJson)
  final num downPayment;
  @JsonKey(name: 'paid_total', fromJson: _numFromJson)
  final num paidTotal;
  @JsonKey(name: 'balance_due', fromJson: _numFromJson)
  final num balanceDue;
  @JsonKey(name: 'interest_type', fromJson: _intFromJson)
  final int interestType;
  @JsonKey(name: 'interest_type_label', fromJson: _stringFromJson)
  final String interestTypeLabel;
  @JsonKey(name: 'interest_value', fromJson: _numFromJson)
  final num interestValue;
  @JsonKey(name: 'monthly_amount', fromJson: _numFromJson)
  final num monthlyAmount;
  @JsonKey(fromJson: _intFromJson)
  final int months;
  @JsonKey(name: 'start_date', fromJson: _stringFromJson)
  final String startDate;
  @JsonKey(name: 'end_date', fromJson: _stringFromJson)
  final String endDate;

  factory ActiveContractModel.fromJson(Map<String, dynamic> json) =>
      _$ActiveContractModelFromJson(json);

  Map<String, dynamic> toJson() => _$ActiveContractModelToJson(this);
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
