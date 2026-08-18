// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_store_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StockStoreModel _$StockStoreModelFromJson(Map<String, dynamic> json) =>
    StockStoreModel(
      code: stringFromJson(json['code']),
      name: stringFromJson(json['name']),
    );

Map<String, dynamic> _$StockStoreModelToJson(StockStoreModel instance) =>
    <String, dynamic>{'code': instance.code, 'name': instance.name};
