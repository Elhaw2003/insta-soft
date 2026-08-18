// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_basic_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerBasicModel _$CustomerBasicModelFromJson(Map<String, dynamic> json) =>
    CustomerBasicModel(
      code: stringFromJson(json['code']),
      name: stringFromJson(json['name']),
      address: nullableStringFromJson(json['address']),
      phone: nullableStringFromJson(json['phone']),
    );

Map<String, dynamic> _$CustomerBasicModelToJson(CustomerBasicModel instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'address': instance.address,
      'phone': instance.phone,
    };
