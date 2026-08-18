// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guarantor_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuarantorModel _$GuarantorModelFromJson(Map<String, dynamic> json) =>
    GuarantorModel(
      guarantorName: stringFromJson(json['guarantor_name']),
      guarantorCode: stringFromJson(json['guarantor_code']),
      contractsCount: intFromJson(json['contracts_count']),
      finalSum: numFromJson(json['final_sum']),
      paidSum: numFromJson(json['paid_sum']),
      balanceDueSum: numFromJson(json['balance_due_sum']),
    );

Map<String, dynamic> _$GuarantorModelToJson(GuarantorModel instance) =>
    <String, dynamic>{
      'guarantor_name': instance.guarantorName,
      'guarantor_code': instance.guarantorCode,
      'contracts_count': instance.contractsCount,
      'final_sum': instance.finalSum,
      'paid_sum': instance.paidSum,
      'balance_due_sum': instance.balanceDueSum,
    };
