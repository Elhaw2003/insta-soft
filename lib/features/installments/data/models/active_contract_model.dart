import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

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

  @JsonKey(fromJson: intFromJson)
  final int id;
  @JsonKey(name: 'invoice_number', fromJson: stringFromJson)
  final String invoiceNumber;
  @JsonKey(name: 'customer_name', fromJson: stringFromJson)
  final String customerName;
  @JsonKey(name: 'guarantor_name', fromJson: stringFromJson)
  final String guarantorName;
  @JsonKey(fromJson: stringFromJson)
  final String notes;
  @JsonKey(name: 'final_amount', fromJson: numFromJson)
  final num finalAmount;
  @JsonKey(name: 'down_payment', fromJson: numFromJson)
  final num downPayment;
  @JsonKey(name: 'paid_total', fromJson: numFromJson)
  final num paidTotal;
  @JsonKey(name: 'balance_due', fromJson: numFromJson)
  final num balanceDue;
  @JsonKey(name: 'interest_type', fromJson: intFromJson)
  final int interestType;
  @JsonKey(name: 'interest_type_label', fromJson: stringFromJson)
  final String interestTypeLabel;
  @JsonKey(name: 'interest_value', fromJson: numFromJson)
  final num interestValue;
  @JsonKey(name: 'monthly_amount', fromJson: numFromJson)
  final num monthlyAmount;
  @JsonKey(fromJson: intFromJson)
  final int months;
  @JsonKey(name: 'start_date', fromJson: stringFromJson)
  final String startDate;
  @JsonKey(name: 'end_date', fromJson: stringFromJson)
  final String endDate;

  factory ActiveContractModel.fromJson(Map<String, dynamic> json) =>
      _$ActiveContractModelFromJson(json);

  Map<String, dynamic> toJson() => _$ActiveContractModelToJson(this);
}
