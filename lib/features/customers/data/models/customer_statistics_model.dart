import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'customer_statistics_model.g.dart';

@JsonSerializable(explicitToJson: true)
class CustomerStatisticsModel {
  const CustomerStatisticsModel({
    required this.customer,
    required this.current,
    required this.previous,
    required this.trends,
    required this.monthly,
  });

  final CustomerStatisticsCustomerModel customer;
  final CustomerPeriodStatsModel current;
  final CustomerPeriodStatsModel previous;
  final CustomerTrendsModel trends;
  final List<CustomerMonthlyStatsModel> monthly;

  factory CustomerStatisticsModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerStatisticsModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerStatisticsModelToJson(this);
}

@JsonSerializable()
class CustomerStatisticsCustomerModel {
  const CustomerStatisticsCustomerModel({
    required this.code,
    required this.name,
    required this.balance,
  });

  @JsonKey(fromJson: stringFromJson)
  final String code;
  @JsonKey(fromJson: stringFromJson)
  final String name;
  @JsonKey(fromJson: numFromJson)
  final num balance;

  factory CustomerStatisticsCustomerModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerStatisticsCustomerModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$CustomerStatisticsCustomerModelToJson(this);
}

@JsonSerializable()
class CustomerPeriodStatsModel {
  const CustomerPeriodStatsModel({
    required this.sales,
    required this.profit,
    required this.returns,
    required this.qtySold,
    required this.purchases,
    required this.purchaseReturns,
  });

  @JsonKey(fromJson: numFromJson)
  final num sales;
  @JsonKey(fromJson: numFromJson)
  final num profit;
  @JsonKey(fromJson: numFromJson)
  final num returns;
  @JsonKey(name: 'qty_sold', fromJson: numFromJson)
  final num qtySold;
  @JsonKey(fromJson: numFromJson)
  final num purchases;
  @JsonKey(name: 'purchase_returns', fromJson: numFromJson)
  final num purchaseReturns;

  factory CustomerPeriodStatsModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerPeriodStatsModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerPeriodStatsModelToJson(this);
}

@JsonSerializable()
class CustomerTrendsModel {
  const CustomerTrendsModel({
    required this.sales,
    required this.profit,
    required this.returns,
    required this.qtySold,
  });

  @JsonKey(fromJson: stringFromJson)
  final String sales;
  @JsonKey(fromJson: stringFromJson)
  final String profit;
  @JsonKey(fromJson: stringFromJson)
  final String returns;
  @JsonKey(name: 'qty_sold', fromJson: stringFromJson)
  final String qtySold;

  factory CustomerTrendsModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerTrendsModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerTrendsModelToJson(this);
}

@JsonSerializable()
class CustomerMonthlyStatsModel {
  const CustomerMonthlyStatsModel({
    required this.month,
    required this.sales,
    required this.profit,
  });

  @JsonKey(fromJson: intFromJson)
  final int month;
  @JsonKey(fromJson: numFromJson)
  final num sales;
  @JsonKey(fromJson: numFromJson)
  final num profit;

  factory CustomerMonthlyStatsModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerMonthlyStatsModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerMonthlyStatsModelToJson(this);
}
