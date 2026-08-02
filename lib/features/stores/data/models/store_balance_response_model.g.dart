// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_balance_response_model.dart';

StoreBalanceResponseModel _$StoreBalanceResponseModelFromJson(
  Map<String, dynamic> json,
) => StoreBalanceResponseModel(
  data: (json['data'] as List? ?? const [])
      .whereType<Map>()
      .map(
        (item) =>
            StoreBalanceItemModel.fromJson(Map<String, dynamic>.from(item)),
      )
      .toList(),
  meta: StoreBalanceMetaModel.fromJson(
    Map<String, dynamic>.from(json['meta'] as Map? ?? const {}),
  ),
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
  currentPage: _intFromJson(json['current_page']),
  lastPage: _intFromJson(json['last_page']),
  perPage: _intFromJson(json['per_page']),
  total: _intFromJson(json['total']),
);

Map<String, dynamic> _$StoreBalanceMetaModelToJson(
  StoreBalanceMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
