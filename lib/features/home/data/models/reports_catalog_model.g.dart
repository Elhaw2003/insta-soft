// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reports_catalog_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportsCatalogModel _$ReportsCatalogModelFromJson(Map<String, dynamic> json) =>
    ReportsCatalogModel(groups: _groupsFromJson(json['groups']));

Map<String, dynamic> _$ReportsCatalogModelToJson(
  ReportsCatalogModel instance,
) => <String, dynamic>{
  'groups': instance.groups.map((e) => e.toJson()).toList(),
};

ReportGroupModel _$ReportGroupModelFromJson(Map<String, dynamic> json) =>
    ReportGroupModel(
      key: _stringFromJson(json['key']),
      nameAr: _stringFromJson(json['name_ar']),
      reports: _reportsFromJson(json['reports']),
    );

Map<String, dynamic> _$ReportGroupModelToJson(ReportGroupModel instance) =>
    <String, dynamic>{
      'key': instance.key,
      'name_ar': instance.nameAr,
      'reports': instance.reports.map((e) => e.toJson()).toList(),
    };

ReportItemModel _$ReportItemModelFromJson(Map<String, dynamic> json) =>
    ReportItemModel(
      key: _stringFromJson(json['key']),
      nameAr: _stringFromJson(json['name_ar']),
      endpoint: _stringFromJson(json['endpoint']),
      params: _stringListFromJson(json['params']),
    );

Map<String, dynamic> _$ReportItemModelToJson(ReportItemModel instance) =>
    <String, dynamic>{
      'key': instance.key,
      'name_ar': instance.nameAr,
      'endpoint': instance.endpoint,
      'params': instance.params,
    };
