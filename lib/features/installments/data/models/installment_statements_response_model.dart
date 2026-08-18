import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_statement_model.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'installment_statements_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class InstallmentStatementsResponseModel {
  const InstallmentStatementsResponseModel({
    required this.data,
    required this.meta,
    required this.totals,
  });

  final List<InstallmentStatementModel> data;
  final InstallmentStatementsMetaModel meta;
  final InstallmentStatementsTotalsModel totals;

  factory InstallmentStatementsResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$InstallmentStatementsResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$InstallmentStatementsResponseModelToJson(this);
}

@JsonSerializable()
class InstallmentStatementsMetaModel {
  const InstallmentStatementsMetaModel({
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

  factory InstallmentStatementsMetaModel.fromJson(Map<String, dynamic> json) =>
      _$InstallmentStatementsMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$InstallmentStatementsMetaModelToJson(this);
}

@JsonSerializable()
class InstallmentStatementsTotalsModel {
  const InstallmentStatementsTotalsModel({
    required this.contractsCount,
    required this.finalAmountSum,
    required this.paidTotalSum,
    required this.balanceDueSum,
  });

  @JsonKey(name: 'contracts_count', fromJson: intFromJson)
  final int contractsCount;
  @JsonKey(name: 'final_amount_sum', fromJson: numFromJson)
  final num finalAmountSum;
  @JsonKey(name: 'paid_total_sum', fromJson: numFromJson)
  final num paidTotalSum;
  @JsonKey(name: 'balance_due_sum', fromJson: numFromJson)
  final num balanceDueSum;

  factory InstallmentStatementsTotalsModel.fromJson(
    Map<String, dynamic> json,
  ) => _$InstallmentStatementsTotalsModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$InstallmentStatementsTotalsModelToJson(this);
}
