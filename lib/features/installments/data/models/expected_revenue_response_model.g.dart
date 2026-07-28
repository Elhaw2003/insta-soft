// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expected_revenue_response_model.dart';

ExpectedRevenueResponseModel _$ExpectedRevenueResponseModelFromJson(
  Map<String, dynamic> json,
) => ExpectedRevenueResponseModel(
  data: (json['data'] as List? ?? const [])
      .whereType<Map>()
      .map(
        (item) =>
            ExpectedRevenueModel.fromJson(Map<String, dynamic>.from(item)),
      )
      .toList(),
  meta: ExpectedRevenueMetaModel.fromJson(
    Map<String, dynamic>.from(json['meta'] as Map? ?? const {}),
  ),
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
  currentPage: _intFromJson(json['current_page']),
  lastPage: _intFromJson(json['last_page']),
  perPage: _intFromJson(json['per_page']),
  total: _intFromJson(json['total']),
);

Map<String, dynamic> _$ExpectedRevenueMetaModelToJson(
  ExpectedRevenueMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
