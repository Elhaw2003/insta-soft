// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_cost_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InventoryCostResponseModel _$InventoryCostResponseModelFromJson(
  Map<String, dynamic> json,
) => InventoryCostResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => InventoryCostItemModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: InventoryCostMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
  totals: InventoryCostTotalsModel.fromJson(
    json['totals'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$InventoryCostResponseModelToJson(
  InventoryCostResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
  'totals': instance.totals.toJson(),
};

InventoryCostMetaModel _$InventoryCostMetaModelFromJson(
  Map<String, dynamic> json,
) => InventoryCostMetaModel(
  currentPage: intFromJson(json['current_page']),
  lastPage: intFromJson(json['last_page']),
  perPage: intFromJson(json['per_page']),
  total: intFromJson(json['total']),
);

Map<String, dynamic> _$InventoryCostMetaModelToJson(
  InventoryCostMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};

InventoryCostTotalsModel _$InventoryCostTotalsModelFromJson(
  Map<String, dynamic> json,
) => InventoryCostTotalsModel(costSum: stringFromJson(json['cost_sum']));

Map<String, dynamic> _$InventoryCostTotalsModelToJson(
  InventoryCostTotalsModel instance,
) => <String, dynamic>{'cost_sum': instance.costSum};
