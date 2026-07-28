// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_contract_model.dart';

ActiveContractModel _$ActiveContractModelFromJson(Map<String, dynamic> json) =>
    ActiveContractModel(
      id: _intFromJson(json['id']),
      invoiceNumber: _stringFromJson(json['invoice_number']),
      customerName: _stringFromJson(json['customer_name']),
      guarantorName: _stringFromJson(json['guarantor_name']),
      notes: _stringFromJson(json['notes']),
      finalAmount: _numFromJson(json['final_amount']),
      downPayment: _numFromJson(json['down_payment']),
      paidTotal: _numFromJson(json['paid_total']),
      balanceDue: _numFromJson(json['balance_due']),
      interestType: _intFromJson(json['interest_type']),
      interestTypeLabel: _stringFromJson(json['interest_type_label']),
      interestValue: _numFromJson(json['interest_value']),
      monthlyAmount: _numFromJson(json['monthly_amount']),
      months: _intFromJson(json['months']),
      startDate: _stringFromJson(json['start_date']),
      endDate: _stringFromJson(json['end_date']),
    );

Map<String, dynamic> _$ActiveContractModelToJson(
  ActiveContractModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'invoice_number': instance.invoiceNumber,
  'customer_name': instance.customerName,
  'guarantor_name': instance.guarantorName,
  'notes': instance.notes,
  'final_amount': instance.finalAmount,
  'down_payment': instance.downPayment,
  'paid_total': instance.paidTotal,
  'balance_due': instance.balanceDue,
  'interest_type': instance.interestType,
  'interest_type_label': instance.interestTypeLabel,
  'interest_value': instance.interestValue,
  'monthly_amount': instance.monthlyAmount,
  'months': instance.months,
  'start_date': instance.startDate,
  'end_date': instance.endDate,
};
