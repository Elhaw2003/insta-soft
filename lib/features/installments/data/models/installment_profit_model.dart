import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'installment_profit_model.g.dart';

@JsonSerializable()
class InstallmentProfitModel {
  const InstallmentProfitModel({
    required this.id,
    required this.customerName,
    required this.totalAmount,
    required this.interestType,
    required this.interestTypeLabel,
    required this.interestValue,
    required this.profit,
    required this.finalAmount,
  });

  @JsonKey(fromJson: intFromJson)
  final int id;
  @JsonKey(name: 'customer_name', fromJson: stringFromJson)
  final String customerName;
  @JsonKey(name: 'total_amount', fromJson: numFromJson)
  final num totalAmount;
  @JsonKey(name: 'interest_type', fromJson: intFromJson)
  final int interestType;
  @JsonKey(name: 'interest_type_label', fromJson: stringFromJson)
  final String interestTypeLabel;
  @JsonKey(name: 'interest_value', fromJson: numFromJson)
  final num interestValue;
  @JsonKey(fromJson: numFromJson)
  final num profit;
  @JsonKey(name: 'final_amount', fromJson: numFromJson)
  final num finalAmount;

  factory InstallmentProfitModel.fromJson(Map<String, dynamic> json) =>
      _$InstallmentProfitModelFromJson(json);

  Map<String, dynamic> toJson() => _$InstallmentProfitModelToJson(this);
}
