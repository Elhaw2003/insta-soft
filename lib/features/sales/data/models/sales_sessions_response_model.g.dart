// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sales_sessions_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SalesSessionsResponseModel _$SalesSessionsResponseModelFromJson(
  Map<String, dynamic> json,
) => SalesSessionsResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => SalesSessionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: SalesSessionsMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SalesSessionsResponseModelToJson(
  SalesSessionsResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
};

SalesSessionsMetaModel _$SalesSessionsMetaModelFromJson(
  Map<String, dynamic> json,
) => SalesSessionsMetaModel(
  currentPage: intFromJson(json['current_page']),
  lastPage: intFromJson(json['last_page']),
  perPage: intFromJson(json['per_page']),
  total: intFromJson(json['total']),
);

Map<String, dynamic> _$SalesSessionsMetaModelToJson(
  SalesSessionsMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
