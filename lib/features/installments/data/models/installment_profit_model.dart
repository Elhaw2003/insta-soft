import 'package:json_annotation/json_annotation.dart';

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

  @JsonKey(fromJson: _intFromJson)
  final int id;
  @JsonKey(name: 'customer_name', fromJson: _stringFromJson)
  final String customerName;
  @JsonKey(name: 'total_amount', fromJson: _numFromJson)
  final num totalAmount;
  @JsonKey(name: 'interest_type', fromJson: _intFromJson)
  final int interestType;
  @JsonKey(name: 'interest_type_label', fromJson: _stringFromJson)
  final String interestTypeLabel;
  @JsonKey(name: 'interest_value', fromJson: _numFromJson)
  final num interestValue;
  @JsonKey(fromJson: _numFromJson)
  final num profit;
  @JsonKey(name: 'final_amount', fromJson: _numFromJson)
  final num finalAmount;

  factory InstallmentProfitModel.fromJson(Map<String, dynamic> json) =>
      _$InstallmentProfitModelFromJson(json);

  Map<String, dynamic> toJson() => _$InstallmentProfitModelToJson(this);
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
