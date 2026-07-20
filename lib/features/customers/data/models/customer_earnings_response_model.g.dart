// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_earnings_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerEarningsResponseModel _$CustomerEarningsResponseModelFromJson(
  Map<String, dynamic> json,
) => CustomerEarningsResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => CustomerEarningModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: CustomerBalancesMetaModel.fromJson(
    json['meta'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$CustomerEarningsResponseModelToJson(
  CustomerEarningsResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
};
