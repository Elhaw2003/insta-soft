// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_account_movement_model.dart';

SupplierAccountMovementModel _$SupplierAccountMovementModelFromJson(
  Map<String, dynamic> json,
) => SupplierAccountMovementModel(
  date: _stringFromJson(json['date']),
  debit: _numFromJson(json['debit']),
  credit: _numFromJson(json['credit']),
  runningBalance: _numFromJson(json['running_balance']),
);

Map<String, dynamic> _$SupplierAccountMovementModelToJson(
  SupplierAccountMovementModel instance,
) => <String, dynamic>{
  'date': instance.date,
  'debit': instance.debit,
  'credit': instance.credit,
  'running_balance': instance.runningBalance,
};
