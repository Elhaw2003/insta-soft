import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/installments/data/models/active_contract_model.dart';

part 'active_contracts_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ActiveContractsResponseModel {
  const ActiveContractsResponseModel({
    required this.data,
    required this.meta,
  });

  final List<ActiveContractModel> data;
  final ActiveContractsMetaModel meta;

  factory ActiveContractsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ActiveContractsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ActiveContractsResponseModelToJson(this);
}

@JsonSerializable()
class ActiveContractsMetaModel {
  const ActiveContractsMetaModel({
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

  factory ActiveContractsMetaModel.fromJson(Map<String, dynamic> json) =>
      _$ActiveContractsMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$ActiveContractsMetaModelToJson(this);
}

int _intFromJson(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}
