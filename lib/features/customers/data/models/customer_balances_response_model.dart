import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';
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

  @JsonKey(name: 'current_page', fromJson: intFromJson)
  final int currentPage;
  @JsonKey(name: 'last_page', fromJson: intFromJson)
  final int lastPage;
  @JsonKey(name: 'per_page', fromJson: intFromJson)
  final int perPage;
  @JsonKey(fromJson: intFromJson)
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

  @JsonKey(fromJson: intFromJson)
  final int count;
  @JsonKey(name: 'balance_sum', fromJson: numFromJson)
  final num balanceSum;

  factory CustomerBalancesTotalsModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerBalancesTotalsModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerBalancesTotalsModelToJson(this);
}
