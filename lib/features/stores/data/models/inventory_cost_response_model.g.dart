// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_cost_response_model.dart';

InventoryCostResponseModel _$InventoryCostResponseModelFromJson(
  Map<String, dynamic> json,
) => InventoryCostResponseModel(
  data: (json['data'] as List? ?? const [])
      .whereType<Map>()
      .map(
        (item) =>
            InventoryCostItemModel.fromJson(Map<String, dynamic>.from(item)),
      )
      .toList(),
  meta: InventoryCostMetaModel.fromJson(
    Map<String, dynamic>.from(json['meta'] as Map? ?? const {}),
  ),
  totals: InventoryCostTotalsModel.fromJson(
    Map<String, dynamic>.from(json['totals'] as Map? ?? const {}),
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
  currentPage: _intFromJson(json['current_page']),
  lastPage: _intFromJson(json['last_page']),
  perPage: _intFromJson(json['per_page']),
  total: _intFromJson(json['total']),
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
) => InventoryCostTotalsModel(costSum: _stringFromJson(json['cost_sum']));

Map<String, dynamic> _$InventoryCostTotalsModelToJson(
  InventoryCostTotalsModel instance,
) => <String, dynamic>{'cost_sum': instance.costSum};
