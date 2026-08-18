// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_earning_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerEarningModel _$CustomerEarningModelFromJson(
  Map<String, dynamic> json,
) => CustomerEarningModel(
  code: stringFromJson(json['code']),
  name: stringFromJson(json['name']),
  profit: numFromJson(json['profit']),
  address: nullableStringFromJson(json['address']),
  phone: nullableStringFromJson(json['phone']),
);

Map<String, dynamic> _$CustomerEarningModelToJson(
  CustomerEarningModel instance,
) => <String, dynamic>{
  'code': instance.code,
  'name': instance.name,
  'profit': instance.profit,
  'address': instance.address,
  'phone': instance.phone,
};
