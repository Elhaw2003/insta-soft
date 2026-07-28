// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_stores_response_model.dart';

StockStoresResponseModel _$StockStoresResponseModelFromJson(
  Map<String, dynamic> json,
) => StockStoresResponseModel(
  data: (json['data'] as List? ?? const [])
      .whereType<Map>()
      .map((item) => StockStoreModel.fromJson(Map<String, dynamic>.from(item)))
      .toList(),
);

Map<String, dynamic> _$StockStoresResponseModelToJson(
  StockStoresResponseModel instance,
) => <String, dynamic>{'data': instance.data.map((e) => e.toJson()).toList()};
