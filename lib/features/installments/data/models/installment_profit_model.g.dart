// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'installment_profit_model.dart';

InstallmentProfitModel _$InstallmentProfitModelFromJson(
  Map<String, dynamic> json,
) => InstallmentProfitModel(
  id: _intFromJson(json['id']),
  customerName: _stringFromJson(json['customer_name']),
  totalAmount: _numFromJson(json['total_amount']),
  interestType: _intFromJson(json['interest_type']),
  interestTypeLabel: _stringFromJson(json['interest_type_label']),
  interestValue: _numFromJson(json['interest_value']),
  profit: _numFromJson(json['profit']),
  finalAmount: _numFromJson(json['final_amount']),
);

Map<String, dynamic> _$InstallmentProfitModelToJson(
  InstallmentProfitModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'customer_name': instance.customerName,
  'total_amount': instance.totalAmount,
  'interest_type': instance.interestType,
  'interest_type_label': instance.interestTypeLabel,
  'interest_value': instance.interestValue,
  'profit': instance.profit,
  'final_amount': instance.finalAmount,
};
