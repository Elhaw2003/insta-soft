// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_movement_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreMovementResponseModel _$StoreMovementResponseModelFromJson(
  Map<String, dynamic> json,
) => StoreMovementResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => StoreMovementItemModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: StoreMovementMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StoreMovementResponseModelToJson(
  StoreMovementResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
};

StoreMovementMetaModel _$StoreMovementMetaModelFromJson(
  Map<String, dynamic> json,
) => StoreMovementMetaModel(
  currentPage: intFromJson(json['current_page']),
  lastPage: intFromJson(json['last_page']),
  perPage: intFromJson(json['per_page']),
  total: intFromJson(json['total']),
);

Map<String, dynamic> _$StoreMovementMetaModelToJson(
  StoreMovementMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
