// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expected_revenue_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExpectedRevenueModel _$ExpectedRevenueModelFromJson(
  Map<String, dynamic> json,
) => ExpectedRevenueModel(
  month: intFromJson(json['month']),
  year: intFromJson(json['year']),
  expected: numFromJson(json['expected']),
  installmentsCount: intFromJson(json['installments_count']),
);

Map<String, dynamic> _$ExpectedRevenueModelToJson(
  ExpectedRevenueModel instance,
) => <String, dynamic>{
  'month': instance.month,
  'year': instance.year,
  'expected': instance.expected,
  'installments_count': instance.installmentsCount,
};
