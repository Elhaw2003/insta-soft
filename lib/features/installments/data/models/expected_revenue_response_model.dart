import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/installments/data/models/expected_revenue_model.dart';

part 'expected_revenue_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ExpectedRevenueResponseModel {
  const ExpectedRevenueResponseModel({
    required this.data,
    required this.meta,
  });

  final List<ExpectedRevenueModel> data;
  final ExpectedRevenueMetaModel meta;

  factory ExpectedRevenueResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ExpectedRevenueResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ExpectedRevenueResponseModelToJson(this);
}

@JsonSerializable()
class ExpectedRevenueMetaModel {
  const ExpectedRevenueMetaModel({
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
  });

  @JsonKey(name: 'current_page', fromJson: _intFromJson)
  final int currentPage;
  @JsonKey(name: 'last_page', fromJson: _intFromJson)
  final int lastPage;
  @JsonKey(name: 'per_page', fromJson: _intFromJson)
  final int perPage;
  @JsonKey(fromJson: _intFromJson)
  final int total;

  factory ExpectedRevenueMetaModel.fromJson(Map<String, dynamic> json) =>
      _$ExpectedRevenueMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$ExpectedRevenueMetaModelToJson(this);
}

int _intFromJson(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}
