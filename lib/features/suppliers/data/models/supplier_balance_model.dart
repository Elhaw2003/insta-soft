import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'supplier_balance_model.g.dart';

@JsonSerializable()
class SupplierBalanceModel {
  const SupplierBalanceModel({
    required this.code,
    required this.name,
    required this.balance,
    required this.creditLimit,
    required this.address,
    required this.phone,
  });

  @JsonKey(fromJson: stringFromJson)
  final String code;
  @JsonKey(fromJson: stringFromJson)
  final String name;
  @JsonKey(fromJson: numFromJson)
  final num balance;
  @JsonKey(name: 'credit_limit', fromJson: numFromJson)
  final num creditLimit;
  @JsonKey(fromJson: nullableStringFromJson)
  final String address;
  @JsonKey(fromJson: nullableStringFromJson)
  final String phone;

  factory SupplierBalanceModel.fromJson(Map<String, dynamic> json) =>
      _$SupplierBalanceModelFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierBalanceModelToJson(this);
}
