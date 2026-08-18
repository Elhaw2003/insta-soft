import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'supplier_account_movement_model.g.dart';

@JsonSerializable()
class SupplierAccountMovementModel {
  const SupplierAccountMovementModel({
    required this.date,
    required this.debit,
    required this.credit,
    required this.runningBalance,
  });

  @JsonKey(fromJson: stringFromJson)
  final String date;
  @JsonKey(fromJson: numFromJson)
  final num debit;
  @JsonKey(fromJson: numFromJson)
  final num credit;
  @JsonKey(name: 'running_balance', fromJson: numFromJson)
  final num runningBalance;

  factory SupplierAccountMovementModel.fromJson(Map<String, dynamic> json) =>
      _$SupplierAccountMovementModelFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierAccountMovementModelToJson(this);
}
