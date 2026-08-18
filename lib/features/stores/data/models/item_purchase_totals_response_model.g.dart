// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_purchase_totals_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ItemPurchaseTotalsResponseModel _$ItemPurchaseTotalsResponseModelFromJson(
  Map<String, dynamic> json,
) => ItemPurchaseTotalsResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => ItemPurchaseTotalModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: ItemPurchaseTotalsMetaModel.fromJson(
    json['meta'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$ItemPurchaseTotalsResponseModelToJson(
  ItemPurchaseTotalsResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
};

ItemPurchaseTotalsMetaModel _$ItemPurchaseTotalsMetaModelFromJson(
  Map<String, dynamic> json,
) => ItemPurchaseTotalsMetaModel(
  currentPage: intFromJson(json['current_page']),
  lastPage: intFromJson(json['last_page']),
  perPage: intFromJson(json['per_page']),
  total: intFromJson(json['total']),
);

Map<String, dynamic> _$ItemPurchaseTotalsMetaModelToJson(
  ItemPurchaseTotalsMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
