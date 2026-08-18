import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/installments/data/models/overdue_installment_model.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'overdue_installments_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class OverdueInstallmentsResponseModel {
  const OverdueInstallmentsResponseModel({
    required this.data,
    required this.meta,
    required this.totals,
  });

  final List<OverdueInstallmentModel> data;
  final OverdueInstallmentsMetaModel meta;
  final OverdueInstallmentsTotalsModel totals;

  factory OverdueInstallmentsResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$OverdueInstallmentsResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$OverdueInstallmentsResponseModelToJson(this);
}

@JsonSerializable()
class OverdueInstallmentsMetaModel {
  const OverdueInstallmentsMetaModel({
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

  factory OverdueInstallmentsMetaModel.fromJson(Map<String, dynamic> json) =>
      _$OverdueInstallmentsMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$OverdueInstallmentsMetaModelToJson(this);
}

@JsonSerializable()
class OverdueInstallmentsTotalsModel {
  const OverdueInstallmentsTotalsModel({
    required this.installmentsCount,
    required this.totalAmount,
    required this.totalRemaining,
  });

  @JsonKey(name: 'installments_count', fromJson: intFromJson)
  final int installmentsCount;
  @JsonKey(name: 'total_amount', fromJson: numFromJson)
  final num totalAmount;
  @JsonKey(name: 'total_remaining', fromJson: numFromJson)
  final num totalRemaining;

  factory OverdueInstallmentsTotalsModel.fromJson(Map<String, dynamic> json) =>
      _$OverdueInstallmentsTotalsModelFromJson(json);

  Map<String, dynamic> toJson() => _$OverdueInstallmentsTotalsModelToJson(this);
}
