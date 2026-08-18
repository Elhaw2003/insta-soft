// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_items_movement_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PurchaseItemsMovementResponseModel _$PurchaseItemsMovementResponseModelFromJson(
  Map<String, dynamic> json,
) => PurchaseItemsMovementResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => PurchaseItemMovementModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: PurchaseItemsMovementMetaModel.fromJson(
    json['meta'] as Map<String, dynamic>,
  ),
  totals: PurchaseItemsMovementTotalsModel.fromJson(
    json['totals'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$PurchaseItemsMovementResponseModelToJson(
  PurchaseItemsMovementResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
  'totals': instance.totals.toJson(),
};

PurchaseItemsMovementMetaModel _$PurchaseItemsMovementMetaModelFromJson(
  Map<String, dynamic> json,
) => PurchaseItemsMovementMetaModel(
  currentPage: intFromJson(json['current_page']),
  lastPage: intFromJson(json['last_page']),
  perPage: intFromJson(json['per_page']),
  total: intFromJson(json['total']),
);

Map<String, dynamic> _$PurchaseItemsMovementMetaModelToJson(
  PurchaseItemsMovementMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};

PurchaseItemsMovementTotalsModel _$PurchaseItemsMovementTotalsModelFromJson(
  Map<String, dynamic> json,
) => PurchaseItemsMovementTotalsModel(
  qtySum: numFromJson(json['qty_sum']),
  totalSum: numFromJson(json['total_sum']),
);

Map<String, dynamic> _$PurchaseItemsMovementTotalsModelToJson(
  PurchaseItemsMovementTotalsModel instance,
) => <String, dynamic>{
  'qty_sum': instance.qtySum,
  'total_sum': instance.totalSum,
};
