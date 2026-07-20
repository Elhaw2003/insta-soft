// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_balance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerBalanceModel _$CustomerBalanceModelFromJson(
  Map<String, dynamic> json,
) => CustomerBalanceModel(
  code: _stringFromJson(json['code']),
  name: _stringFromJson(json['name']),
  balance: _numFromJson(json['balance']),
  creditLimit: _numFromJson(json['credit_limit']),
  address: _nullableStringFromJson(json['address']),
  phone: _nullableStringFromJson(json['phone']),
);

Map<String, dynamic> _$CustomerBalanceModelToJson(
  CustomerBalanceModel instance,
) => <String, dynamic>{
  'code': instance.code,
  'name': instance.name,
  'balance': instance.balance,
  'credit_limit': instance.creditLimit,
  'address': instance.address,
  'phone': instance.phone,
};
