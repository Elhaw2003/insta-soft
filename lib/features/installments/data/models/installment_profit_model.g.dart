// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'installment_profit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InstallmentProfitModel _$InstallmentProfitModelFromJson(
  Map<String, dynamic> json,
) => InstallmentProfitModel(
  id: intFromJson(json['id']),
  customerName: stringFromJson(json['customer_name']),
  totalAmount: numFromJson(json['total_amount']),
  interestType: intFromJson(json['interest_type']),
  interestTypeLabel: stringFromJson(json['interest_type_label']),
  interestValue: numFromJson(json['interest_value']),
  profit: numFromJson(json['profit']),
  finalAmount: numFromJson(json['final_amount']),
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
