// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_net_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PurchaseNetResponseModel _$PurchaseNetResponseModelFromJson(
  Map<String, dynamic> json,
) => PurchaseNetResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => PurchaseNetBucketModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PurchaseNetResponseModelToJson(
  PurchaseNetResponseModel instance,
) => <String, dynamic>{'data': instance.data.map((e) => e.toJson()).toList()};
