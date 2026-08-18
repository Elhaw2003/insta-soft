import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/installments/data/models/active_contract_model.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'active_contracts_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ActiveContractsResponseModel {
  const ActiveContractsResponseModel({required this.data, required this.meta});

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

  @JsonKey(name: 'current_page', fromJson: intFromJson)
  final int currentPage;
  @JsonKey(name: 'last_page', fromJson: intFromJson)
  final int lastPage;
  @JsonKey(name: 'per_page', fromJson: intFromJson)
  final int perPage;
  @JsonKey(fromJson: intFromJson)
  final int total;

  factory ActiveContractsMetaModel.fromJson(Map<String, dynamic> json) =>
      _$ActiveContractsMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$ActiveContractsMetaModelToJson(this);
}
