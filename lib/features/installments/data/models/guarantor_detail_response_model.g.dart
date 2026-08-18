// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guarantor_detail_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuarantorDetailResponseModel _$GuarantorDetailResponseModelFromJson(
  Map<String, dynamic> json,
) => GuarantorDetailResponseModel(
  data: GuarantorDetailDataModel.fromJson(json['data'] as Map<String, dynamic>),
  meta: GuarantorDetailMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GuarantorDetailResponseModelToJson(
  GuarantorDetailResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.toJson(),
  'meta': instance.meta.toJson(),
};

GuarantorDetailDataModel _$GuarantorDetailDataModelFromJson(
  Map<String, dynamic> json,
) => GuarantorDetailDataModel(
  guarantorName: stringFromJson(json['guarantor_name']),
  guarantorCode: stringFromJson(json['guarantor_code']),
  contracts: _contractsFromJson(json['contracts']),
);

Map<String, dynamic> _$GuarantorDetailDataModelToJson(
  GuarantorDetailDataModel instance,
) => <String, dynamic>{
  'guarantor_name': instance.guarantorName,
  'guarantor_code': instance.guarantorCode,
  'contracts': instance.contracts.map((e) => e.toJson()).toList(),
};

GuarantorDetailMetaModel _$GuarantorDetailMetaModelFromJson(
  Map<String, dynamic> json,
) => GuarantorDetailMetaModel(
  currentPage: intFromJson(json['current_page']),
  lastPage: intFromJson(json['last_page']),
  perPage: intFromJson(json['per_page']),
  total: intFromJson(json['total']),
);

Map<String, dynamic> _$GuarantorDetailMetaModelToJson(
  GuarantorDetailMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
