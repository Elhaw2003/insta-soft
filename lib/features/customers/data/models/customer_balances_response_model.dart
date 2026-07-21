import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_balance_model.dart';

part 'customer_balances_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class CustomerBalancesResponseModel {
  const CustomerBalancesResponseModel({
    required this.data,
    required this.meta,
    required this.totals,
  });

  final List<CustomerBalanceModel> data;
  final CustomerBalancesMetaModel meta;
  final CustomerBalancesTotalsModel totals;

  factory CustomerBalancesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerBalancesResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerBalancesResponseModelToJson(this);
}

@JsonSerializable()
class CustomerBalancesMetaModel {
  const CustomerBalancesMetaModel({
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

  factory CustomerBalancesMetaModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerBalancesMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerBalancesMetaModelToJson(this);
}

@JsonSerializable()
class CustomerBalancesTotalsModel {
  const CustomerBalancesTotalsModel({
    required this.count,
    required this.balanceSum,
  });

  @JsonKey(fromJson: _intFromJson)
  final int count;
  @JsonKey(name: 'balance_sum', fromJson: _numFromJson)
  final num balanceSum;

  factory CustomerBalancesTotalsModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerBalancesTotalsModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerBalancesTotalsModelToJson(this);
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
