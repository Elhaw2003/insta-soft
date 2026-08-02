// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_movement_response_model.dart';

StoreMovementResponseModel _$StoreMovementResponseModelFromJson(
  Map<String, dynamic> json,
) => StoreMovementResponseModel(
  data: (json['data'] as List? ?? const [])
      .whereType<Map>()
      .map(
        (item) => StoreMovementItemModel.fromJson(
          Map<String, dynamic>.from(item),
        ),
      )
      .toList(),
  meta: StoreMovementMetaModel.fromJson(
    Map<String, dynamic>.from(json['meta'] as Map? ?? const {}),
  ),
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
  currentPage: _intFromJson(json['current_page']),
  lastPage: _intFromJson(json['last_page']),
  perPage: _intFromJson(json['per_page']),
  total: _intFromJson(json['total']),
);

Map<String, dynamic> _$StoreMovementMetaModelToJson(
  StoreMovementMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
