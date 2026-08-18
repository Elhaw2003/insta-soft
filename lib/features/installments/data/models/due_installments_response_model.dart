import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/installments/data/models/due_installment_model.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'due_installments_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class DueInstallmentsResponseModel {
  const DueInstallmentsResponseModel({
    required this.data,
    required this.meta,
    required this.totals,
  });

  final List<DueInstallmentModel> data;
  final DueInstallmentsMetaModel meta;
  final DueInstallmentsTotalsModel totals;

  factory DueInstallmentsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$DueInstallmentsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$DueInstallmentsResponseModelToJson(this);
}

@JsonSerializable()
class DueInstallmentsMetaModel {
  const DueInstallmentsMetaModel({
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

  factory DueInstallmentsMetaModel.fromJson(Map<String, dynamic> json) =>
      _$DueInstallmentsMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$DueInstallmentsMetaModelToJson(this);
}

@JsonSerializable()
class DueInstallmentsTotalsModel {
  const DueInstallmentsTotalsModel({
    required this.installmentsCount,
    required this.amountSum,
    required this.remainingSum,
  });

  @JsonKey(name: 'installments_count', fromJson: intFromJson)
  final int installmentsCount;
  @JsonKey(name: 'amount_sum', fromJson: numFromJson)
  final num amountSum;
  @JsonKey(name: 'remaining_sum', fromJson: numFromJson)
  final num remainingSum;

  factory DueInstallmentsTotalsModel.fromJson(Map<String, dynamic> json) =>
      _$DueInstallmentsTotalsModelFromJson(json);

  Map<String, dynamic> toJson() => _$DueInstallmentsTotalsModelToJson(this);
}
