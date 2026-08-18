// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_balance_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreBalanceResponseModel _$StoreBalanceResponseModelFromJson(
  Map<String, dynamic> json,
) => StoreBalanceResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => StoreBalanceItemModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: StoreBalanceMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StoreBalanceResponseModelToJson(
  StoreBalanceResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
};

StoreBalanceMetaModel _$StoreBalanceMetaModelFromJson(
  Map<String, dynamic> json,
) => StoreBalanceMetaModel(
  currentPage: intFromJson(json['current_page']),
  lastPage: intFromJson(json['last_page']),
  perPage: intFromJson(json['per_page']),
  total: intFromJson(json['total']),
);

Map<String, dynamic> _$StoreBalanceMetaModelToJson(
  StoreBalanceMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
