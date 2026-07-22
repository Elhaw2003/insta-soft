import 'package:json_annotation/json_annotation.dart';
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

  @JsonKey(name: 'current_page', fromJson: _intFromJson)
  final int currentPage;
  @JsonKey(name: 'last_page', fromJson: _intFromJson)
  final int lastPage;
  @JsonKey(name: 'per_page', fromJson: _intFromJson)
  final int perPage;
  @JsonKey(fromJson: _intFromJson)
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

  @JsonKey(fromJson: _intFromJson)
  final int count;
  @JsonKey(name: 'balance_sum', fromJson: _numFromJson)
  final num balanceSum;

  factory SupplierBalancesTotalsModel.fromJson(Map<String, dynamic> json) =>
      _$SupplierBalancesTotalsModelFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierBalancesTotalsModelToJson(this);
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
