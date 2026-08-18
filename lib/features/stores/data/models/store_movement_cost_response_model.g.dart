// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_movement_cost_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreMovementCostResponseModel _$StoreMovementCostResponseModelFromJson(
  Map<String, dynamic> json,
) => StoreMovementCostResponseModel(
  data: (json['data'] as List<dynamic>)
      .map(
        (e) => StoreMovementCostItemModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  meta: StoreMovementCostMetaModel.fromJson(
    json['meta'] as Map<String, dynamic>,
  ),
  totals: StoreMovementCostTotalsModel.fromJson(
    json['totals'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$StoreMovementCostResponseModelToJson(
  StoreMovementCostResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
  'totals': instance.totals.toJson(),
};

StoreMovementCostMetaModel _$StoreMovementCostMetaModelFromJson(
  Map<String, dynamic> json,
) => StoreMovementCostMetaModel(
  currentPage: intFromJson(json['current_page']),
  lastPage: intFromJson(json['last_page']),
  perPage: intFromJson(json['per_page']),
  total: intFromJson(json['total']),
);

Map<String, dynamic> _$StoreMovementCostMetaModelToJson(
  StoreMovementCostMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};

StoreMovementCostTotalsModel _$StoreMovementCostTotalsModelFromJson(
  Map<String, dynamic> json,
) => StoreMovementCostTotalsModel(costSum: stringFromJson(json['cost_sum']));

Map<String, dynamic> _$StoreMovementCostTotalsModelToJson(
  StoreMovementCostTotalsModel instance,
) => <String, dynamic>{'cost_sum': instance.costSum};
