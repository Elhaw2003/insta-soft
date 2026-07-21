// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_balances_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupplierBalancesResponseModel _$SupplierBalancesResponseModelFromJson(
  Map<String, dynamic> json,
) => SupplierBalancesResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => SupplierBalanceModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: SupplierBalancesMetaModel.fromJson(
    json['meta'] as Map<String, dynamic>,
  ),
  totals: SupplierBalancesTotalsModel.fromJson(
    json['totals'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$SupplierBalancesResponseModelToJson(
  SupplierBalancesResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
  'totals': instance.totals.toJson(),
};

SupplierBalancesMetaModel _$SupplierBalancesMetaModelFromJson(
  Map<String, dynamic> json,
) => SupplierBalancesMetaModel(
  currentPage: _intFromJson(json['current_page']),
  lastPage: _intFromJson(json['last_page']),
  perPage: _intFromJson(json['per_page']),
  total: _intFromJson(json['total']),
);

Map<String, dynamic> _$SupplierBalancesMetaModelToJson(
  SupplierBalancesMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};

SupplierBalancesTotalsModel _$SupplierBalancesTotalsModelFromJson(
  Map<String, dynamic> json,
) => SupplierBalancesTotalsModel(
  count: _intFromJson(json['count']),
  balanceSum: _numFromJson(json['balance_sum']),
);

Map<String, dynamic> _$SupplierBalancesTotalsModelToJson(
  SupplierBalancesTotalsModel instance,
) => <String, dynamic>{
  'count': instance.count,
  'balance_sum': instance.balanceSum,
};
