// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guarantor_contract_model.dart';

GuarantorContractModel _$GuarantorContractModelFromJson(
  Map<String, dynamic> json,
) => GuarantorContractModel(
  contractId: _intFromJson(json['contract_id']),
  customerName: _stringFromJson(json['customer_name']),
  finalAmount: _numFromJson(json['final_amount']),
  paidTotal: _numFromJson(json['paid_total']),
  balanceDue: _numFromJson(json['balance_due']),
);

Map<String, dynamic> _$GuarantorContractModelToJson(
  GuarantorContractModel instance,
) => <String, dynamic>{
  'contract_id': instance.contractId,
  'customer_name': instance.customerName,
  'final_amount': instance.finalAmount,
  'paid_total': instance.paidTotal,
  'balance_due': instance.balanceDue,
};
