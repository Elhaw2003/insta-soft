// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_purchase_totals_response_model.dart';

ItemPurchaseTotalsResponseModel _$ItemPurchaseTotalsResponseModelFromJson(
  Map<String, dynamic> json,
) => ItemPurchaseTotalsResponseModel(
  data: (json['data'] as List? ?? const [])
      .whereType<Map>()
      .map(
        (item) =>
            ItemPurchaseTotalModel.fromJson(Map<String, dynamic>.from(item)),
      )
      .toList(),
  meta: ItemPurchaseTotalsMetaModel.fromJson(
    Map<String, dynamic>.from(json['meta'] as Map? ?? const {}),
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
  currentPage: _intFromJson(json['current_page']),
  lastPage: _intFromJson(json['last_page']),
  perPage: _intFromJson(json['per_page']),
  total: _intFromJson(json['total']),
);

Map<String, dynamic> _$ItemPurchaseTotalsMetaModelToJson(
  ItemPurchaseTotalsMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
