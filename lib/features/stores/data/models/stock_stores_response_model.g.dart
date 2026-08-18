// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_stores_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StockStoresResponseModel _$StockStoresResponseModelFromJson(
  Map<String, dynamic> json,
) => StockStoresResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => StockStoreModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$StockStoresResponseModelToJson(
  StockStoresResponseModel instance,
) => <String, dynamic>{'data': instance.data.map((e) => e.toJson()).toList()};
