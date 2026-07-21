// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_stagnant_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerStagnantResponseModel _$CustomerStagnantResponseModelFromJson(
  Map<String, dynamic> json,
) => CustomerStagnantResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => CustomerBasicModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: CustomerBalancesMetaModel.fromJson(
    json['meta'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$CustomerStagnantResponseModelToJson(
  CustomerStagnantResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
};
