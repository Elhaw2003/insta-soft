import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_balances_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_earning_model.dart';

part 'customer_earnings_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class CustomerEarningsResponseModel {
  const CustomerEarningsResponseModel({
    required this.data,
    required this.meta,
  });

  final List<CustomerEarningModel> data;
  final CustomerBalancesMetaModel meta;

  factory CustomerEarningsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerEarningsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerEarningsResponseModelToJson(this);
}
