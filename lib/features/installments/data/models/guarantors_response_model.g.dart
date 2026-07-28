// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guarantors_response_model.dart';

GuarantorsResponseModel _$GuarantorsResponseModelFromJson(
  Map<String, dynamic> json,
) => GuarantorsResponseModel(
  data: (json['data'] as List? ?? const [])
      .whereType<Map>()
      .map((item) => GuarantorModel.fromJson(Map<String, dynamic>.from(item)))
      .toList(),
  meta: GuarantorsMetaModel.fromJson(
    Map<String, dynamic>.from(json['meta'] as Map? ?? const {}),
  ),
);

Map<String, dynamic> _$GuarantorsResponseModelToJson(
  GuarantorsResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
};

GuarantorsMetaModel _$GuarantorsMetaModelFromJson(Map<String, dynamic> json) =>
    GuarantorsMetaModel(
      currentPage: _intFromJson(json['current_page']),
      lastPage: _intFromJson(json['last_page']),
      perPage: _intFromJson(json['per_page']),
      total: _intFromJson(json['total']),
    );

Map<String, dynamic> _$GuarantorsMetaModelToJson(
  GuarantorsMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
