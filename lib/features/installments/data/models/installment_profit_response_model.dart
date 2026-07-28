import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_profit_model.dart';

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

  Map<String, dynamic> toJson() =>
      _$InstallmentProfitResponseModelToJson(this);
}

@JsonSerializable()
class InstallmentProfitMetaModel {
  const InstallmentProfitMetaModel({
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

  factory InstallmentProfitMetaModel.fromJson(Map<String, dynamic> json) =>
      _$InstallmentProfitMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$InstallmentProfitMetaModelToJson(this);
}

@JsonSerializable()
class InstallmentProfitTotalsModel {
  const InstallmentProfitTotalsModel({required this.profitSum});

  @JsonKey(name: 'profit_sum', fromJson: _numFromJson)
  final num profitSum;

  factory InstallmentProfitTotalsModel.fromJson(Map<String, dynamic> json) =>
      _$InstallmentProfitTotalsModelFromJson(json);

  Map<String, dynamic> toJson() => _$InstallmentProfitTotalsModelToJson(this);
}

int _intFromJson(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
