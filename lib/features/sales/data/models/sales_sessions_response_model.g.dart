// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sales_sessions_response_model.dart';

SalesSessionsResponseModel _$SalesSessionsResponseModelFromJson(
  Map<String, dynamic> json,
) => SalesSessionsResponseModel(
  data: (json['data'] as List<dynamic>? ?? [])
      .map((e) => SalesSessionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: SalesSessionsMetaModel.fromJson(
    Map<String, dynamic>.from(json['meta'] as Map? ?? const {}),
  ),
);

Map<String, dynamic> _$SalesSessionsResponseModelToJson(
  SalesSessionsResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
};

SalesSessionsMetaModel _$SalesSessionsMetaModelFromJson(
  Map<String, dynamic> json,
) {
  final currentPage = _intFromJson(json['current_page']);
  final perPage = _intFromJson(json['per_page']);
  final total = _intFromJson(json['total']);
  var lastPage = _intFromJson(json['last_page']);
  if (lastPage <= 0) {
    lastPage = perPage <= 0 ? 1 : ((total + perPage - 1) ~/ perPage);
    if (lastPage < 1) lastPage = 1;
  }

  return SalesSessionsMetaModel(
    currentPage: currentPage,
    lastPage: lastPage,
    perPage: perPage,
    total: total,
  );
}

Map<String, dynamic> _$SalesSessionsMetaModelToJson(
  SalesSessionsMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
