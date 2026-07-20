// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_balances_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerBalancesResponseModel _$CustomerBalancesResponseModelFromJson(
  Map<String, dynamic> json,
) => CustomerBalancesResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => CustomerBalanceModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: CustomerBalancesMetaModel.fromJson(
    json['meta'] as Map<String, dynamic>,
  ),
  totals: CustomerBalancesTotalsModel.fromJson(
    json['totals'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$CustomerBalancesResponseModelToJson(
  CustomerBalancesResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
  'totals': instance.totals.toJson(),
};

CustomerBalancesMetaModel _$CustomerBalancesMetaModelFromJson(
  Map<String, dynamic> json,
) => CustomerBalancesMetaModel(
  currentPage: _intFromJson(json['current_page']),
  lastPage: _intFromJson(json['last_page']),
  perPage: _intFromJson(json['per_page']),
  total: _intFromJson(json['total']),
);

Map<String, dynamic> _$CustomerBalancesMetaModelToJson(
  CustomerBalancesMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};

CustomerBalancesTotalsModel _$CustomerBalancesTotalsModelFromJson(
  Map<String, dynamic> json,
) => CustomerBalancesTotalsModel(
  count: _intFromJson(json['count']),
  balanceSum: _numFromJson(json['balance_sum']),
);

Map<String, dynamic> _$CustomerBalancesTotalsModelToJson(
  CustomerBalancesTotalsModel instance,
) => <String, dynamic>{
  'count': instance.count,
  'balance_sum': instance.balanceSum,
};
