import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/installments/data/models/guarantor_contract_model.dart';

part 'guarantor_detail_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GuarantorDetailResponseModel {
  const GuarantorDetailResponseModel({
    required this.data,
    required this.meta,
  });

  final GuarantorDetailDataModel data;
  final GuarantorDetailMetaModel meta;

  factory GuarantorDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GuarantorDetailResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GuarantorDetailResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GuarantorDetailDataModel {
  const GuarantorDetailDataModel({
    required this.guarantorName,
    required this.guarantorCode,
    required this.contracts,
  });

  @JsonKey(name: 'guarantor_name', fromJson: _stringFromJson)
  final String guarantorName;
  @JsonKey(name: 'guarantor_code', fromJson: _stringFromJson)
  final String guarantorCode;
  @JsonKey(fromJson: _contractsFromJson)
  final List<GuarantorContractModel> contracts;

  factory GuarantorDetailDataModel.fromJson(Map<String, dynamic> json) =>
      _$GuarantorDetailDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$GuarantorDetailDataModelToJson(this);
}

@JsonSerializable()
class GuarantorDetailMetaModel {
  const GuarantorDetailMetaModel({
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
  });

  @JsonKey(name: 'current_page', fromJson: _intFromJson)
  final int currentPage;
  @JsonKey(name: 'last_page', fromJson: _intFromJson)
  final int lastPage;
  @JsonKey(name: 'per_page', fromJson: _intFromJson)
  final int perPage;
  @JsonKey(fromJson: _intFromJson)
  final int total;

  factory GuarantorDetailMetaModel.fromJson(Map<String, dynamic> json) =>
      _$GuarantorDetailMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$GuarantorDetailMetaModelToJson(this);
}

List<GuarantorContractModel> _contractsFromJson(dynamic value) {
  if (value is! List) return const [];
  return value
      .whereType<Map>()
      .map(
        (item) =>
            GuarantorContractModel.fromJson(Map<String, dynamic>.from(item)),
      )
      .toList();
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

int _intFromJson(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}
