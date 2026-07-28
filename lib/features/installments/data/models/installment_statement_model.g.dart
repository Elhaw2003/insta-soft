// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'installment_statement_model.dart';

InstallmentStatementModel _$InstallmentStatementModelFromJson(
  Map<String, dynamic> json,
) => InstallmentStatementModel(
  contractId: _intFromJson(json['contract_id']),
  customerName: _stringFromJson(json['customer_name']),
  status: _intFromJson(json['status']),
  statusLabel: _stringFromJson(json['status_label']),
  finalAmount: _numFromJson(json['final_amount']),
  downPayment: _numFromJson(json['down_payment']),
  remainingAmount: _numFromJson(json['remaining_amount']),
  paidTotal: _numFromJson(json['paid_total']),
  balanceDue: _numFromJson(json['balance_due']),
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
