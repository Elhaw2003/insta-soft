// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sales_session_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SalesSessionModel _$SalesSessionModelFromJson(Map<String, dynamic> json) =>
    SalesSessionModel(
      sessionNum: stringFromJson(json['num']),
      date: stringFromJson(json['date']),
      timeIn: stringFromJson(json['time_in']),
      timeOut: stringFromJson(json['time_out']),
      user: stringFromJson(json['user']),
      name: stringFromJson(json['name']),
      openingBalance: numFromJson(json['opening_balance']),
      total: numFromJson(json['total']),
      pay: numFromJson(json['pay']),
    );

Map<String, dynamic> _$SalesSessionModelToJson(SalesSessionModel instance) =>
    <String, dynamic>{
      'num': instance.sessionNum,
      'date': instance.date,
      'time_in': instance.timeIn,
      'time_out': instance.timeOut,
      'user': instance.user,
      'name': instance.name,
      'opening_balance': instance.openingBalance,
      'total': instance.total,
      'pay': instance.pay,
    };
