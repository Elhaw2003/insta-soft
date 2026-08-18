// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'installment_statement_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InstallmentStatementModel _$InstallmentStatementModelFromJson(
  Map<String, dynamic> json,
) => InstallmentStatementModel(
  contractId: intFromJson(json['contract_id']),
  customerName: stringFromJson(json['customer_name']),
  status: intFromJson(json['status']),
  statusLabel: stringFromJson(json['status_label']),
  finalAmount: numFromJson(json['final_amount']),
  downPayment: numFromJson(json['down_payment']),
  remainingAmount: numFromJson(json['remaining_amount']),
  paidTotal: numFromJson(json['paid_total']),
  balanceDue: numFromJson(json['balance_due']),
);

Map<String, dynamic> _$InstallmentStatementModelToJson(
  InstallmentStatementModel instance,
) => <String, dynamic>{
  'contract_id': instance.contractId,
  'customer_name': instance.customerName,
  'status': instance.status,
  'status_label': instance.statusLabel,
  'final_amount': instance.finalAmount,
  'down_payment': instance.downPayment,
  'remaining_amount': instance.remainingAmount,
  'paid_total': instance.paidTotal,
  'balance_due': instance.balanceDue,
};
