// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sales_items_movement_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SalesItemsMovementResponseModel _$SalesItemsMovementResponseModelFromJson(
  Map<String, dynamic> json,
) => SalesItemsMovementResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => SalesItemMovementModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: SalesItemsMovementMetaModel.fromJson(
    json['meta'] as Map<String, dynamic>,
  ),
  totals: SalesItemsMovementTotalsModel.fromJson(
    json['totals'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$SalesItemsMovementResponseModelToJson(
  SalesItemsMovementResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
  'totals': instance.totals.toJson(),
};

SalesItemsMovementMetaModel _$SalesItemsMovementMetaModelFromJson(
  Map<String, dynamic> json,
) => SalesItemsMovementMetaModel(
  currentPage: intFromJson(json['current_page']),
  lastPage: intFromJson(json['last_page']),
  perPage: intFromJson(json['per_page']),
  total: intFromJson(json['total']),
);

Map<String, dynamic> _$SalesItemsMovementMetaModelToJson(
  SalesItemsMovementMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};

SalesItemsMovementTotalsModel _$SalesItemsMovementTotalsModelFromJson(
  Map<String, dynamic> json,
) => SalesItemsMovementTotalsModel(
  qtySum: numFromJson(json['qty_sum']),
  totalSum: numFromJson(json['total_sum']),
);

Map<String, dynamic> _$SalesItemsMovementTotalsModelToJson(
  SalesItemsMovementTotalsModel instance,
) => <String, dynamic>{
  'qty_sum': instance.qtySum,
  'total_sum': instance.totalSum,
};
