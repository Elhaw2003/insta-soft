// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_account_movement_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupplierAccountMovementModel _$SupplierAccountMovementModelFromJson(
  Map<String, dynamic> json,
) => SupplierAccountMovementModel(
  date: stringFromJson(json['date']),
  debit: numFromJson(json['debit']),
  credit: numFromJson(json['credit']),
  runningBalance: numFromJson(json['running_balance']),
);

Map<String, dynamic> _$SupplierAccountMovementModelToJson(
  SupplierAccountMovementModel instance,
) => <String, dynamic>{
  'date': instance.date,
  'debit': instance.debit,
  'credit': instance.credit,
  'running_balance': instance.runningBalance,
};
