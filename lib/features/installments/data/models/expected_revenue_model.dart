import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'expected_revenue_model.g.dart';

@JsonSerializable()
class ExpectedRevenueModel {
  const ExpectedRevenueModel({
    required this.month,
    required this.year,
    required this.expected,
    required this.installmentsCount,
  });

  @JsonKey(fromJson: intFromJson)
  final int month;
  @JsonKey(fromJson: intFromJson)
  final int year;
  @JsonKey(fromJson: numFromJson)
  final num expected;
  @JsonKey(name: 'installments_count', fromJson: intFromJson)
  final int installmentsCount;

  factory ExpectedRevenueModel.fromJson(Map<String, dynamic> json) =>
      _$ExpectedRevenueModelFromJson(json);

  Map<String, dynamic> toJson() => _$ExpectedRevenueModelToJson(this);
}
