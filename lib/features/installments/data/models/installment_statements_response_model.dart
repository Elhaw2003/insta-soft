import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/installments/data/models/installment_statement_model.dart';

part 'installment_statements_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class InstallmentStatementsResponseModel {
  const InstallmentStatementsResponseModel({
    required this.data,
    required this.meta,
  });

  final List<InstallmentStatementModel> data;
  final InstallmentStatementsMetaModel meta;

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

  @JsonKey(name: 'current_page', fromJson: _intFromJson)
  final int currentPage;
  @JsonKey(name: 'last_page', fromJson: _intFromJson)
  final int lastPage;
  @JsonKey(name: 'per_page', fromJson: _intFromJson)
  final int perPage;
  @JsonKey(fromJson: _intFromJson)
  final int total;

  factory InstallmentStatementsMetaModel.fromJson(Map<String, dynamic> json) =>
      _$InstallmentStatementsMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$InstallmentStatementsMetaModelToJson(this);
}

class InstallmentStatementsSummary {
  const InstallmentStatementsSummary({
    required this.contractsCount,
    required this.totalPaid,
    required this.totalBalanceDue,
  });

  final int contractsCount;
  final num totalPaid;
  final num totalBalanceDue;

  factory InstallmentStatementsSummary.fromStatements(
    List<InstallmentStatementModel> statements,
  ) {
    num totalPaid = 0;
    num totalBalanceDue = 0;
    for (final statement in statements) {
      totalPaid += statement.paidTotal;
      totalBalanceDue += statement.balanceDue;
    }
    return InstallmentStatementsSummary(
      contractsCount: statements.length,
      totalPaid: totalPaid,
      totalBalanceDue: totalBalanceDue,
    );
  }
}

int _intFromJson(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}
