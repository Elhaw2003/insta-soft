// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_account_movement_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerAccountMovementModel _$CustomerAccountMovementModelFromJson(
  Map<String, dynamic> json,
) => CustomerAccountMovementModel(
  date: stringFromJson(json['date']),
  debit: numFromJson(json['debit']),
  credit: numFromJson(json['credit']),
  runningBalance: numFromJson(json['running_balance']),
);

Map<String, dynamic> _$CustomerAccountMovementModelToJson(
  CustomerAccountMovementModel instance,
) => <String, dynamic>{
  'date': instance.date,
  'debit': instance.debit,
  'credit': instance.credit,
  'running_balance': instance.runningBalance,
};
