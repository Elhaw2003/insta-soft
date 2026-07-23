// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_items_movement_response_model.dart';

PurchaseItemsMovementResponseModel _$PurchaseItemsMovementResponseModelFromJson(
  Map<String, dynamic> json,
) => PurchaseItemsMovementResponseModel(
  data: (json['data'] as List<dynamic>? ?? [])
      .map((e) => PurchaseItemMovementModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: PurchaseItemsMovementMetaModel.fromJson(
    Map<String, dynamic>.from(json['meta'] as Map? ?? const {}),
  ),
  totals: PurchaseItemsMovementTotalsModel.fromJson(
    Map<String, dynamic>.from(json['totals'] as Map? ?? const {}),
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
) {
  final currentPage = _intFromJson(json['current_page']);
  final perPage = _intFromJson(json['per_page']);
  final total = _intFromJson(json['total']);
  var lastPage = _intFromJson(json['last_page']);
  if (lastPage <= 0) {
    lastPage = perPage <= 0 ? 1 : ((total + perPage - 1) ~/ perPage);
    if (lastPage < 1) lastPage = 1;
  }

  return PurchaseItemsMovementMetaModel(
    currentPage: currentPage,
    lastPage: lastPage,
    perPage: perPage,
    total: total,
  );
}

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
  qtySum: _numFromJson(json['qty_sum']),
  totalSum: _numFromJson(json['total_sum']),
);

Map<String, dynamic> _$PurchaseItemsMovementTotalsModelToJson(
  PurchaseItemsMovementTotalsModel instance,
) => <String, dynamic>{
  'qty_sum': instance.qtySum,
  'total_sum': instance.totalSum,
};
