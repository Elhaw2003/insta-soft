import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'customer_basic_model.g.dart';

@JsonSerializable()
class CustomerBasicModel {
  const CustomerBasicModel({
    required this.code,
    required this.name,
    required this.address,
    required this.phone,
  });

  @JsonKey(fromJson: stringFromJson)
  final String code;
  @JsonKey(fromJson: stringFromJson)
  final String name;
  @JsonKey(fromJson: nullableStringFromJson)
  final String address;
  @JsonKey(fromJson: nullableStringFromJson)
  final String phone;

  factory CustomerBasicModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerBasicModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerBasicModelToJson(this);
}
