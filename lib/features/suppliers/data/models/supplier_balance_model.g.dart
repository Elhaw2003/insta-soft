// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_balance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupplierBalanceModel _$SupplierBalanceModelFromJson(
  Map<String, dynamic> json,
) => SupplierBalanceModel(
  code: stringFromJson(json['code']),
  name: stringFromJson(json['name']),
  balance: numFromJson(json['balance']),
  creditLimit: numFromJson(json['credit_limit']),
  address: nullableStringFromJson(json['address']),
  phone: nullableStringFromJson(json['phone']),
);

Map<String, dynamic> _$SupplierBalanceModelToJson(
  SupplierBalanceModel instance,
) => <String, dynamic>{
  'code': instance.code,
  'name': instance.name,
  'balance': instance.balance,
  'credit_limit': instance.creditLimit,
  'address': instance.address,
  'phone': instance.phone,
};
