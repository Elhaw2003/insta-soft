// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_item_totals_response_model.dart';

PurchaseItemTotalsResponseModel _$PurchaseItemTotalsResponseModelFromJson(
  Map<String, dynamic> json,
) => PurchaseItemTotalsResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => PurchaseItemTotalModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: PurchaseItemTotalsMetaModel.fromJson(
    json['meta'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$PurchaseItemTotalsResponseModelToJson(
  PurchaseItemTotalsResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
};

PurchaseItemTotalsMetaModel _$PurchaseItemTotalsMetaModelFromJson(
  Map<String, dynamic> json,
) {
  return PurchaseItemTotalsMetaModel(
    currentPage: _intFromJson(json['current_page']),
    lastPage: _intFromJson(json['last_page']),
    perPage: _intFromJson(json['per_page']),
    total: _intFromJson(json['total']),
  );
}

Map<String, dynamic> _$PurchaseItemTotalsMetaModelToJson(
  PurchaseItemTotalsMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
