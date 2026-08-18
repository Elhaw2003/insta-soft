import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/installments/data/models/expected_revenue_model.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'expected_revenue_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ExpectedRevenueResponseModel {
  const ExpectedRevenueResponseModel({required this.data, required this.meta});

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

  @JsonKey(name: 'current_page', fromJson: intFromJson)
  final int currentPage;
  @JsonKey(name: 'last_page', fromJson: intFromJson)
  final int lastPage;
  @JsonKey(name: 'per_page', fromJson: intFromJson)
  final int perPage;
  @JsonKey(fromJson: intFromJson)
  final int total;

  factory ExpectedRevenueMetaModel.fromJson(Map<String, dynamic> json) =>
      _$ExpectedRevenueMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$ExpectedRevenueMetaModelToJson(this);
}
