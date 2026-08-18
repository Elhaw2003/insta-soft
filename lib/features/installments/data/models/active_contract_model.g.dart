// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_contract_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActiveContractModel _$ActiveContractModelFromJson(Map<String, dynamic> json) =>
    ActiveContractModel(
      id: intFromJson(json['id']),
      invoiceNumber: stringFromJson(json['invoice_number']),
      customerName: stringFromJson(json['customer_name']),
      guarantorName: stringFromJson(json['guarantor_name']),
      notes: stringFromJson(json['notes']),
      finalAmount: numFromJson(json['final_amount']),
      downPayment: numFromJson(json['down_payment']),
      paidTotal: numFromJson(json['paid_total']),
      balanceDue: numFromJson(json['balance_due']),
      interestType: intFromJson(json['interest_type']),
      interestTypeLabel: stringFromJson(json['interest_type_label']),
      interestValue: numFromJson(json['interest_value']),
      monthlyAmount: numFromJson(json['monthly_amount']),
      months: intFromJson(json['months']),
      startDate: stringFromJson(json['start_date']),
      endDate: stringFromJson(json['end_date']),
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
