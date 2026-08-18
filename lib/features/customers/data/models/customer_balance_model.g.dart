// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_balance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerBalanceModel _$CustomerBalanceModelFromJson(
  Map<String, dynamic> json,
) => CustomerBalanceModel(
  code: stringFromJson(json['code']),
  name: stringFromJson(json['name']),
  balance: numFromJson(json['balance']),
  creditLimit: numFromJson(json['credit_limit']),
  address: nullableStringFromJson(json['address']),
  phone: nullableStringFromJson(json['phone']),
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
