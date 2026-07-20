// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_statistics_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerStatisticsModel _$CustomerStatisticsModelFromJson(
  Map<String, dynamic> json,
) => CustomerStatisticsModel(
  customer: CustomerStatisticsCustomerModel.fromJson(
    json['customer'] as Map<String, dynamic>,
  ),
  current: CustomerPeriodStatsModel.fromJson(
    json['current'] as Map<String, dynamic>,
  ),
  previous: CustomerPeriodStatsModel.fromJson(
    json['previous'] as Map<String, dynamic>,
  ),
  trends: CustomerTrendsModel.fromJson(json['trends'] as Map<String, dynamic>),
  monthly: (json['monthly'] as List<dynamic>)
      .map((e) => CustomerMonthlyStatsModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CustomerStatisticsModelToJson(
  CustomerStatisticsModel instance,
) => <String, dynamic>{
  'customer': instance.customer.toJson(),
  'current': instance.current.toJson(),
  'previous': instance.previous.toJson(),
  'trends': instance.trends.toJson(),
  'monthly': instance.monthly.map((e) => e.toJson()).toList(),
};

CustomerStatisticsCustomerModel _$CustomerStatisticsCustomerModelFromJson(
  Map<String, dynamic> json,
) => CustomerStatisticsCustomerModel(
  code: _stringFromJson(json['code']),
  name: _stringFromJson(json['name']),
  balance: _numFromJson(json['balance']),
);

Map<String, dynamic> _$CustomerStatisticsCustomerModelToJson(
  CustomerStatisticsCustomerModel instance,
) => <String, dynamic>{
  'code': instance.code,
  'name': instance.name,
  'balance': instance.balance,
};

CustomerPeriodStatsModel _$CustomerPeriodStatsModelFromJson(
  Map<String, dynamic> json,
) => CustomerPeriodStatsModel(
  sales: _numFromJson(json['sales']),
  profit: _numFromJson(json['profit']),
  returns: _numFromJson(json['returns']),
  qtySold: _numFromJson(json['qty_sold']),
  purchases: _numFromJson(json['purchases']),
  purchaseReturns: _numFromJson(json['purchase_returns']),
);

Map<String, dynamic> _$CustomerPeriodStatsModelToJson(
  CustomerPeriodStatsModel instance,
) => <String, dynamic>{
  'sales': instance.sales,
  'profit': instance.profit,
  'returns': instance.returns,
  'qty_sold': instance.qtySold,
  'purchases': instance.purchases,
  'purchase_returns': instance.purchaseReturns,
};

CustomerTrendsModel _$CustomerTrendsModelFromJson(Map<String, dynamic> json) =>
    CustomerTrendsModel(
      sales: _stringFromJson(json['sales']),
      profit: _stringFromJson(json['profit']),
      returns: _stringFromJson(json['returns']),
      qtySold: _stringFromJson(json['qty_sold']),
    );

Map<String, dynamic> _$CustomerTrendsModelToJson(
  CustomerTrendsModel instance,
) => <String, dynamic>{
  'sales': instance.sales,
  'profit': instance.profit,
  'returns': instance.returns,
  'qty_sold': instance.qtySold,
};

CustomerMonthlyStatsModel _$CustomerMonthlyStatsModelFromJson(
  Map<String, dynamic> json,
) => CustomerMonthlyStatsModel(
  month: _intFromJson(json['month']),
  sales: _numFromJson(json['sales']),
  profit: _numFromJson(json['profit']),
);

Map<String, dynamic> _$CustomerMonthlyStatsModelToJson(
  CustomerMonthlyStatsModel instance,
) => <String, dynamic>{
  'month': instance.month,
  'sales': instance.sales,
  'profit': instance.profit,
};
