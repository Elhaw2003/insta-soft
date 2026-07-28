// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_count_response_model.dart';

InventoryCountResponseModel _$InventoryCountResponseModelFromJson(
  Map<String, dynamic> json,
) => InventoryCountResponseModel(
  data: (json['data'] as List? ?? const [])
      .whereType<Map>()
      .map(
        (item) => InventoryItemModel.fromJson(Map<String, dynamic>.from(item)),
      )
      .toList(),
  meta: InventoryCountMetaModel.fromJson(
    Map<String, dynamic>.from(json['meta'] as Map? ?? const {}),
  ),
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
  currentPage: _intFromJson(json['current_page']),
  lastPage: _intFromJson(json['last_page']),
  perPage: _intFromJson(json['per_page']),
  total: _intFromJson(json['total']),
);

Map<String, dynamic> _$InventoryCountMetaModelToJson(
  InventoryCountMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
