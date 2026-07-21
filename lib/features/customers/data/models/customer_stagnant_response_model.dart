import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_balances_response_model.dart';
import 'package:insta_soft_app/features/customers/data/models/customer_basic_model.dart';

part 'customer_stagnant_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class CustomerStagnantResponseModel {
  const CustomerStagnantResponseModel({
    required this.data,
    required this.meta,
  });

  final List<CustomerBasicModel> data;
  final CustomerBalancesMetaModel meta;

  factory CustomerStagnantResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerStagnantResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerStagnantResponseModelToJson(this);
}
