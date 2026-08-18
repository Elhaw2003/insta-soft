// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sales_net_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SalesNetResponseModel _$SalesNetResponseModelFromJson(
  Map<String, dynamic> json,
) => SalesNetResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => SalesNetBucketModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SalesNetResponseModelToJson(
  SalesNetResponseModel instance,
) => <String, dynamic>{'data': instance.data.map((e) => e.toJson()).toList()};
