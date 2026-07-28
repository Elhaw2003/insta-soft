// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_contracts_response_model.dart';

ActiveContractsResponseModel _$ActiveContractsResponseModelFromJson(
  Map<String, dynamic> json,
) => ActiveContractsResponseModel(
  data: (json['data'] as List? ?? const [])
      .whereType<Map>()
      .map(
        (item) =>
            ActiveContractModel.fromJson(Map<String, dynamic>.from(item)),
      )
      .toList(),
  meta: ActiveContractsMetaModel.fromJson(
    Map<String, dynamic>.from(json['meta'] as Map? ?? const {}),
  ),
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
  currentPage: _intFromJson(json['current_page']),
  lastPage: _intFromJson(json['last_page']),
  perPage: _intFromJson(json['per_page']),
  total: _intFromJson(json['total']),
);

Map<String, dynamic> _$ActiveContractsMetaModelToJson(
  ActiveContractsMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
