import 'package:json_annotation/json_annotation.dart';

part 'expected_revenue_model.g.dart';

@JsonSerializable()
class ExpectedRevenueModel {
  const ExpectedRevenueModel({
    required this.month,
    required this.year,
    required this.expected,
    required this.installmentsCount,
  });

  @JsonKey(fromJson: _intFromJson)
  final int month;
  @JsonKey(fromJson: _intFromJson)
  final int year;
  @JsonKey(fromJson: _numFromJson)
  final num expected;
  @JsonKey(name: 'installments_count', fromJson: _intFromJson)
  final int installmentsCount;

  factory ExpectedRevenueModel.fromJson(Map<String, dynamic> json) =>
      _$ExpectedRevenueModelFromJson(json);

  Map<String, dynamic> toJson() => _$ExpectedRevenueModelToJson(this);
}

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
