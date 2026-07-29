// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_sales_totals_response_model.dart';

ItemSalesTotalsResponseModel _$ItemSalesTotalsResponseModelFromJson(
  Map<String, dynamic> json,
) => ItemSalesTotalsResponseModel(
  data: (json['data'] as List? ?? const [])
      .whereType<Map>()
      .map(
        (item) =>
            ItemSalesTotalModel.fromJson(Map<String, dynamic>.from(item)),
      )
      .toList(),
  meta: ItemSalesTotalsMetaModel.fromJson(
    Map<String, dynamic>.from(json['meta'] as Map? ?? const {}),
  ),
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
  currentPage: _intFromJson(json['current_page']),
  lastPage: _intFromJson(json['last_page']),
  perPage: _intFromJson(json['per_page']),
  total: _intFromJson(json['total']),
);

Map<String, dynamic> _$ItemSalesTotalsMetaModelToJson(
  ItemSalesTotalsMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
