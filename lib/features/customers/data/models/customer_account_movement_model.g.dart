// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_account_movement_model.dart';

CustomerAccountMovementModel _$CustomerAccountMovementModelFromJson(
  Map<String, dynamic> json,
) => CustomerAccountMovementModel(
  date: _stringFromJson(json['date']),
  debit: _numFromJson(json['debit']),
  credit: _numFromJson(json['credit']),
  runningBalance: _numFromJson(json['running_balance']),
);

Map<String, dynamic> _$CustomerAccountMovementModelToJson(
  CustomerAccountMovementModel instance,
) => <String, dynamic>{
  'date': instance.date,
  'debit': instance.debit,
  'credit': instance.credit,
  'running_balance': instance.runningBalance,
};
