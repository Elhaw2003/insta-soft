// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guarantors_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuarantorsResponseModel _$GuarantorsResponseModelFromJson(
  Map<String, dynamic> json,
) => GuarantorsResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => GuarantorModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: GuarantorsMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GuarantorsResponseModelToJson(
  GuarantorsResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
};

GuarantorsMetaModel _$GuarantorsMetaModelFromJson(Map<String, dynamic> json) =>
    GuarantorsMetaModel(
      currentPage: intFromJson(json['current_page']),
      lastPage: intFromJson(json['last_page']),
      perPage: intFromJson(json['per_page']),
      total: intFromJson(json['total']),
    );

Map<String, dynamic> _$GuarantorsMetaModelToJson(
  GuarantorsMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
