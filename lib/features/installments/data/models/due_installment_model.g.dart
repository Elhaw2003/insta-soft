// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'due_installment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DueInstallmentModel _$DueInstallmentModelFromJson(Map<String, dynamic> json) =>
    DueInstallmentModel(
      contractId: intFromJson(json['contract_id']),
      customerName: stringFromJson(json['customer_name']),
      installmentNumber: intFromJson(json['installment_number']),
      dueDate: stringFromJson(json['due_date']),
      amount: numFromJson(json['amount']),
      remaining: numFromJson(json['remaining']),
      status: intFromJson(json['status']),
      statusLabel: stringFromJson(json['status_label']),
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
