import 'package:json_annotation/json_annotation.dart';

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

  @JsonKey(name: 'contract_id', fromJson: _intFromJson)
  final int contractId;
  @JsonKey(name: 'customer_name', fromJson: _stringFromJson)
  final String customerName;
  @JsonKey(name: 'final_amount', fromJson: _numFromJson)
  final num finalAmount;
  @JsonKey(name: 'paid_total', fromJson: _numFromJson)
  final num paidTotal;
  @JsonKey(name: 'balance_due', fromJson: _numFromJson)
  final num balanceDue;

  factory GuarantorContractModel.fromJson(Map<String, dynamic> json) =>
      _$GuarantorContractModelFromJson(json);

  Map<String, dynamic> toJson() => _$GuarantorContractModelToJson(this);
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
