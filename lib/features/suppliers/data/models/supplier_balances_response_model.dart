import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';
import 'package:insta_soft_app/features/suppliers/data/models/supplier_balance_model.dart';

part 'supplier_balances_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class SupplierBalancesResponseModel {
  const SupplierBalancesResponseModel({
    required this.data,
    required this.meta,
    required this.totals,
  });

  final List<SupplierBalanceModel> data;
  final SupplierBalancesMetaModel meta;
  final SupplierBalancesTotalsModel totals;

  factory SupplierBalancesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SupplierBalancesResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierBalancesResponseModelToJson(this);
}

@JsonSerializable()
class SupplierBalancesMetaModel {
  const SupplierBalancesMetaModel({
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

  bool get hasNextPage => currentPage < lastPage;

  factory SupplierBalancesMetaModel.fromJson(Map<String, dynamic> json) =>
      _$SupplierBalancesMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierBalancesMetaModelToJson(this);
}

@JsonSerializable()
class SupplierBalancesTotalsModel {
  const SupplierBalancesTotalsModel({
    required this.count,
    required this.balanceSum,
  });

  @JsonKey(fromJson: intFromJson)
  final int count;
  @JsonKey(name: 'balance_sum', fromJson: numFromJson)
  final num balanceSum;

  factory SupplierBalancesTotalsModel.fromJson(Map<String, dynamic> json) =>
      _$SupplierBalancesTotalsModelFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierBalancesTotalsModelToJson(this);
}
