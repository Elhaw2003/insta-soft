// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guarantor_model.dart';

GuarantorModel _$GuarantorModelFromJson(Map<String, dynamic> json) =>
    GuarantorModel(
      guarantorName: _stringFromJson(json['guarantor_name']),
      guarantorCode: _stringFromJson(json['guarantor_code']),
      contractsCount: _intFromJson(json['contracts_count']),
      finalSum: _numFromJson(json['final_sum']),
      paidSum: _numFromJson(json['paid_sum']),
      balanceDueSum: _numFromJson(json['balance_due_sum']),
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
