import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'customer_earning_model.g.dart';

@JsonSerializable()
class CustomerEarningModel {
  const CustomerEarningModel({
    required this.code,
    required this.name,
    required this.profit,
    required this.address,
    required this.phone,
  });

  @JsonKey(fromJson: stringFromJson)
  final String code;
  @JsonKey(fromJson: stringFromJson)
  final String name;
  @JsonKey(fromJson: numFromJson)
  final num profit;
  @JsonKey(fromJson: nullableStringFromJson)
  final String address;
  @JsonKey(fromJson: nullableStringFromJson)
  final String phone;

  factory CustomerEarningModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerEarningModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerEarningModelToJson(this);
}
