import 'package:json_annotation/json_annotation.dart';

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

  @JsonKey(fromJson: _stringFromJson)
  final String code;
  @JsonKey(fromJson: _stringFromJson)
  final String name;
  @JsonKey(fromJson: _numFromJson)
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

  @JsonKey(fromJson: _numFromJson)
  final num sales;
  @JsonKey(fromJson: _numFromJson)
  final num profit;
  @JsonKey(fromJson: _numFromJson)
  final num returns;
  @JsonKey(name: 'qty_sold', fromJson: _numFromJson)
  final num qtySold;
  @JsonKey(fromJson: _numFromJson)
  final num purchases;
  @JsonKey(name: 'purchase_returns', fromJson: _numFromJson)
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

  @JsonKey(fromJson: _stringFromJson)
  final String sales;
  @JsonKey(fromJson: _stringFromJson)
  final String profit;
  @JsonKey(fromJson: _stringFromJson)
  final String returns;
  @JsonKey(name: 'qty_sold', fromJson: _stringFromJson)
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

  @JsonKey(fromJson: _intFromJson)
  final int month;
  @JsonKey(fromJson: _numFromJson)
  final num sales;
  @JsonKey(fromJson: _numFromJson)
  final num profit;

  factory CustomerMonthlyStatsModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerMonthlyStatsModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerMonthlyStatsModelToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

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
