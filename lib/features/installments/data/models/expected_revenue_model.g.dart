// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expected_revenue_model.dart';

ExpectedRevenueModel _$ExpectedRevenueModelFromJson(Map<String, dynamic> json) =>
    ExpectedRevenueModel(
      month: _intFromJson(json['month']),
      year: _intFromJson(json['year']),
      expected: _numFromJson(json['expected']),
      installmentsCount: _intFromJson(json['installments_count']),
    );

Map<String, dynamic> _$ExpectedRevenueModelToJson(
  ExpectedRevenueModel instance,
) => <String, dynamic>{
  'month': instance.month,
  'year': instance.year,
  'expected': instance.expected,
  'installments_count': instance.installmentsCount,
};
