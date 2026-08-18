import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_profit_model.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'installment_profit_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class InstallmentProfitResponseModel {
  const InstallmentProfitResponseModel({
    required this.data,
    required this.meta,
    required this.totals,
  });

  final List<InstallmentProfitModel> data;
  final InstallmentProfitMetaModel meta;
  final InstallmentProfitTotalsModel totals;

  factory InstallmentProfitResponseModel.fromJson(Map<String, dynamic> json) =>
      _$InstallmentProfitResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$InstallmentProfitResponseModelToJson(this);
}

@JsonSerializable()
class InstallmentProfitMetaModel {
  const InstallmentProfitMetaModel({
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

  factory InstallmentProfitMetaModel.fromJson(Map<String, dynamic> json) =>
      _$InstallmentProfitMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$InstallmentProfitMetaModelToJson(this);
}

@JsonSerializable()
class InstallmentProfitTotalsModel {
  const InstallmentProfitTotalsModel({required this.profitSum});

  @JsonKey(name: 'profit_sum', fromJson: numFromJson)
  final num profitSum;

  factory InstallmentProfitTotalsModel.fromJson(Map<String, dynamic> json) =>
      _$InstallmentProfitTotalsModelFromJson(json);

  Map<String, dynamic> toJson() => _$InstallmentProfitTotalsModelToJson(this);
}
