// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overdue_installment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OverdueInstallmentModel _$OverdueInstallmentModelFromJson(
  Map<String, dynamic> json,
) => OverdueInstallmentModel(
  contractId: intFromJson(json['contract_id']),
  customerName: stringFromJson(json['customer_name']),
  installmentNumber: intFromJson(json['installment_number']),
  dueDate: stringFromJson(json['due_date']),
  amount: numFromJson(json['amount']),
  remainingAmount: numFromJson(json['remaining_amount']),
  daysOverdue: intFromJson(json['days_overdue']),
);

Map<String, dynamic> _$OverdueInstallmentModelToJson(
  OverdueInstallmentModel instance,
) => <String, dynamic>{
  'contract_id': instance.contractId,
  'customer_name': instance.customerName,
  'installment_number': instance.installmentNumber,
  'due_date': instance.dueDate,
  'amount': instance.amount,
  'remaining_amount': instance.remainingAmount,
  'days_overdue': instance.daysOverdue,
};
