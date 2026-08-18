// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_count_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InventoryCountResponseModel _$InventoryCountResponseModelFromJson(
  Map<String, dynamic> json,
) => InventoryCountResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => InventoryItemModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: InventoryCountMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$InventoryCountResponseModelToJson(
  InventoryCountResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
};

InventoryCountMetaModel _$InventoryCountMetaModelFromJson(
  Map<String, dynamic> json,
) => InventoryCountMetaModel(
  currentPage: intFromJson(json['current_page']),
  lastPage: intFromJson(json['last_page']),
  perPage: intFromJson(json['per_page']),
  total: intFromJson(json['total']),
);

Map<String, dynamic> _$InventoryCountMetaModelToJson(
  InventoryCountMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
