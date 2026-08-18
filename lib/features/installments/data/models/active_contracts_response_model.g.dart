// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_contracts_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActiveContractsResponseModel _$ActiveContractsResponseModelFromJson(
  Map<String, dynamic> json,
) => ActiveContractsResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => ActiveContractModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: ActiveContractsMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ActiveContractsResponseModelToJson(
  ActiveContractsResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'meta': instance.meta.toJson(),
};

ActiveContractsMetaModel _$ActiveContractsMetaModelFromJson(
  Map<String, dynamic> json,
) => ActiveContractsMetaModel(
  currentPage: intFromJson(json['current_page']),
  lastPage: intFromJson(json['last_page']),
  perPage: intFromJson(json['per_page']),
  total: intFromJson(json['total']),
);

Map<String, dynamic> _$ActiveContractsMetaModelToJson(
  ActiveContractsMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
