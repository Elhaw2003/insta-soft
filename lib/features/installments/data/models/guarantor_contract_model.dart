import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'guarantor_contract_model.g.dart';

@JsonSerializable()
class GuarantorContractModel {
  const GuarantorContractModel({
    required this.contractId,
    required this.customerName,
    required this.finalAmount,
    required this.paidTotal,
    required this.balanceDue,
  });

  @JsonKey(name: 'contract_id', fromJson: intFromJson)
  final int contractId;
  @JsonKey(name: 'customer_name', fromJson: stringFromJson)
  final String customerName;
  @JsonKey(name: 'final_amount', fromJson: numFromJson)
  final num finalAmount;
  @JsonKey(name: 'paid_total', fromJson: numFromJson)
  final num paidTotal;
  @JsonKey(name: 'balance_due', fromJson: numFromJson)
  final num balanceDue;

  factory GuarantorContractModel.fromJson(Map<String, dynamic> json) =>
      _$GuarantorContractModelFromJson(json);

  Map<String, dynamic> toJson() => _$GuarantorContractModelToJson(this);
}
