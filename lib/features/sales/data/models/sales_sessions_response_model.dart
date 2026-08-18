import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_session_model.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'sales_sessions_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class SalesSessionsResponseModel {
  const SalesSessionsResponseModel({required this.data, required this.meta});

  final List<SalesSessionModel> data;
  final SalesSessionsMetaModel meta;

  factory SalesSessionsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SalesSessionsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesSessionsResponseModelToJson(this);
}

@JsonSerializable()
class SalesSessionsMetaModel {
  const SalesSessionsMetaModel({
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

  factory SalesSessionsMetaModel.fromJson(Map<String, dynamic> json) =>
      _$SalesSessionsMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesSessionsMetaModelToJson(this);
}
