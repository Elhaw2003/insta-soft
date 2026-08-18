import 'package:insta_soft_app/core/helpers/json_helpers.dart';
import 'package:json_annotation/json_annotation.dart';

part 'reports_catalog_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ReportsCatalogModel {
  const ReportsCatalogModel({required this.groups});

  @JsonKey(fromJson: _groupsFromJson)
  final List<ReportGroupModel> groups;

  factory ReportsCatalogModel.fromJson(Map<String, dynamic> json) =>
      _$ReportsCatalogModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReportsCatalogModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ReportGroupModel {
  const ReportGroupModel({
    required this.key,
    required this.nameAr,
    required this.reports,
  });

  @JsonKey(fromJson: stringFromJson)
  final String key;
  @JsonKey(name: 'name_ar', fromJson: stringFromJson)
  final String nameAr;
  @JsonKey(fromJson: _reportsFromJson)
  final List<ReportItemModel> reports;

  factory ReportGroupModel.fromJson(Map<String, dynamic> json) =>
      _$ReportGroupModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReportGroupModelToJson(this);
}

@JsonSerializable()
class ReportItemModel {
  const ReportItemModel({
    required this.key,
    required this.nameAr,
    required this.endpoint,
    required this.params,
  });

  @JsonKey(fromJson: stringFromJson)
  final String key;
  @JsonKey(name: 'name_ar', fromJson: stringFromJson)
  final String nameAr;
  @JsonKey(fromJson: stringFromJson)
  final String endpoint;
  @JsonKey(fromJson: _stringListFromJson)
  final List<String> params;

  factory ReportItemModel.fromJson(Map<String, dynamic> json) =>
      _$ReportItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReportItemModelToJson(this);
}

List<ReportGroupModel> _groupsFromJson(dynamic value) {
  if (value is! List) return const [];
  return value
      .whereType<Map>()
      .map((e) => ReportGroupModel.fromJson(Map<String, dynamic>.from(e)))
      .toList();
}

List<ReportItemModel> _reportsFromJson(dynamic value) {
  if (value is! List) return const [];
  return value
      .whereType<Map>()
      .map((e) => ReportItemModel.fromJson(Map<String, dynamic>.from(e)))
      .toList();
}

List<String> _stringListFromJson(dynamic value) {
  if (value is! List) return const [];
  return value
      .map((e) => e?.toString() ?? '')
      .where((e) => e.isNotEmpty)
      .toList();
}
