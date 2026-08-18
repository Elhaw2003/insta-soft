// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_sales_totals_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ItemSalesTotalsResponseModel _$ItemSalesTotalsResponseModelFromJson(
  Map<String, dynamic> json,
) => ItemSalesTotalsResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => ItemSalesTotalModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: ItemSalesTotalsMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ItemSalesTotalsResponseModelToJson(
  ItemSalesTotalsResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
};

ItemSalesTotalsMetaModel _$ItemSalesTotalsMetaModelFromJson(
  Map<String, dynamic> json,
) => ItemSalesTotalsMetaModel(
  currentPage: intFromJson(json['current_page']),
  lastPage: intFromJson(json['last_page']),
  perPage: intFromJson(json['per_page']),
  total: intFromJson(json['total']),
);

Map<String, dynamic> _$ItemSalesTotalsMetaModelToJson(
  ItemSalesTotalsMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
