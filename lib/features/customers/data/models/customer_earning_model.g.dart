// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_earning_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerEarningModel _$CustomerEarningModelFromJson(
  Map<String, dynamic> json,
) => CustomerEarningModel(
  code: _stringFromJson(json['code']),
  name: _stringFromJson(json['name']),
  profit: _numFromJson(json['profit']),
  address: _nullableStringFromJson(json['address']),
  phone: _nullableStringFromJson(json['phone']),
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
