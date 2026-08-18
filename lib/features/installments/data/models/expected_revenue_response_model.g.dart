// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expected_revenue_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExpectedRevenueResponseModel _$ExpectedRevenueResponseModelFromJson(
  Map<String, dynamic> json,
) => ExpectedRevenueResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => ExpectedRevenueModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: ExpectedRevenueMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ExpectedRevenueResponseModelToJson(
  ExpectedRevenueResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
};

ExpectedRevenueMetaModel _$ExpectedRevenueMetaModelFromJson(
  Map<String, dynamic> json,
) => ExpectedRevenueMetaModel(
  currentPage: intFromJson(json['current_page']),
  lastPage: intFromJson(json['last_page']),
  perPage: intFromJson(json['per_page']),
  total: intFromJson(json['total']),
);

Map<String, dynamic> _$ExpectedRevenueMetaModelToJson(
  ExpectedRevenueMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
