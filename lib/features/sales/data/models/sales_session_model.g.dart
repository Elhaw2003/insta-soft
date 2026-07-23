// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sales_session_model.dart';

SalesSessionModel _$SalesSessionModelFromJson(Map<String, dynamic> json) =>
    SalesSessionModel(
      sessionNum: _stringFromJson(json['num']),
      date: _stringFromJson(json['date']),
      timeIn: _stringFromJson(json['time_in']),
      timeOut: _stringFromJson(json['time_out']),
      user: _stringFromJson(json['user']),
      name: _stringFromJson(json['name']),
      openingBalance: _numFromJson(json['opening_balance']),
      total: _numFromJson(json['total']),
      pay: _numFromJson(json['pay']),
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
