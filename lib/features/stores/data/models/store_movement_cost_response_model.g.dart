// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_movement_cost_response_model.dart';

StoreMovementCostResponseModel _$StoreMovementCostResponseModelFromJson(
  Map<String, dynamic> json,
) => StoreMovementCostResponseModel(
  data: (json['data'] as List? ?? const [])
      .whereType<Map>()
      .map(
        (item) => StoreMovementCostItemModel.fromJson(
          Map<String, dynamic>.from(item),
        ),
      )
      .toList(),
  meta: StoreMovementCostMetaModel.fromJson(
    Map<String, dynamic>.from(json['meta'] as Map? ?? const {}),
  ),
  totals: StoreMovementCostTotalsModel.fromJson(
    Map<String, dynamic>.from(json['totals'] as Map? ?? const {}),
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
  currentPage: _intFromJson(json['current_page']),
  lastPage: _intFromJson(json['last_page']),
  perPage: _intFromJson(json['per_page']),
  total: _intFromJson(json['total']),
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
) => StoreMovementCostTotalsModel(costSum: _stringFromJson(json['cost_sum']));

Map<String, dynamic> _$StoreMovementCostTotalsModelToJson(
  StoreMovementCostTotalsModel instance,
) => <String, dynamic>{'cost_sum': instance.costSum};
