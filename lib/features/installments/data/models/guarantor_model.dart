import 'package:json_annotation/json_annotation.dart';

part 'guarantor_model.g.dart';

@JsonSerializable()
class GuarantorModel {
  const GuarantorModel({
    required this.guarantorName,
    required this.guarantorCode,
    required this.contractsCount,
    required this.finalSum,
    required this.paidSum,
    required this.balanceDueSum,
  });

  @JsonKey(name: 'guarantor_name', fromJson: _stringFromJson)
  final String guarantorName;
  @JsonKey(name: 'guarantor_code', fromJson: _stringFromJson)
  final String guarantorCode;
  @JsonKey(name: 'contracts_count', fromJson: _intFromJson)
  final int contractsCount;
  @JsonKey(name: 'final_sum', fromJson: _numFromJson)
  final num finalSum;
  @JsonKey(name: 'paid_sum', fromJson: _numFromJson)
  final num paidSum;
  @JsonKey(name: 'balance_due_sum', fromJson: _numFromJson)
  final num balanceDueSum;

  factory GuarantorModel.fromJson(Map<String, dynamic> json) =>
      _$GuarantorModelFromJson(json);

  Map<String, dynamic> toJson() => _$GuarantorModelToJson(this);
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
