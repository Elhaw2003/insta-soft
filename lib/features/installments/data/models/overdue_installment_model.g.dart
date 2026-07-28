// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overdue_installment_model.dart';

OverdueInstallmentModel _$OverdueInstallmentModelFromJson(
  Map<String, dynamic> json,
) => OverdueInstallmentModel(
  contractId: _intFromJson(json['contract_id']),
  customerName: _stringFromJson(json['customer_name']),
  installmentNumber: _intFromJson(json['installment_number']),
  dueDate: _stringFromJson(json['due_date']),
  amount: _numFromJson(json['amount']),
  remainingAmount: _numFromJson(json['remaining_amount']),
  daysOverdue: _intFromJson(json['days_overdue']),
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
