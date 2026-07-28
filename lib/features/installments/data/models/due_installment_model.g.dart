// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'due_installment_model.dart';

DueInstallmentModel _$DueInstallmentModelFromJson(Map<String, dynamic> json) =>
    DueInstallmentModel(
      contractId: _intFromJson(json['contract_id']),
      customerName: _stringFromJson(json['customer_name']),
      installmentNumber: _intFromJson(json['installment_number']),
      dueDate: _stringFromJson(json['due_date']),
      amount: _numFromJson(json['amount']),
      remaining: _numFromJson(json['remaining']),
      status: _intFromJson(json['status']),
      statusLabel: _stringFromJson(json['status_label']),
    );

Map<String, dynamic> _$DueInstallmentModelToJson(
  DueInstallmentModel instance,
) => <String, dynamic>{
  'contract_id': instance.contractId,
  'customer_name': instance.customerName,
  'installment_number': instance.installmentNumber,
  'due_date': instance.dueDate,
  'amount': instance.amount,
  'remaining': instance.remaining,
  'status': instance.status,
  'status_label': instance.statusLabel,
};
