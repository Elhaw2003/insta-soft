import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'customer_item_movement_model.g.dart';

@JsonSerializable()
class CustomerItemMovementModel {
  const CustomerItemMovementModel({
    required this.date,
    required this.statement,
    required this.docNumber,
    required this.itemCode,
    required this.itemName,
    required this.inQty,
    required this.outQty,
    required this.price,
    required this.total,
    required this.runningBalance,
  });

  @JsonKey(fromJson: stringFromJson)
  final String date;
  @JsonKey(fromJson: stringFromJson)
  final String statement;
  @JsonKey(name: 'doc_number', fromJson: stringFromJson)
  final String docNumber;
  @JsonKey(name: 'item_code', fromJson: stringFromJson)
  final String itemCode;
  @JsonKey(name: 'item_name', fromJson: stringFromJson)
  final String itemName;
  @JsonKey(name: 'in_qty', fromJson: numFromJson)
  final num inQty;
  @JsonKey(name: 'out_qty', fromJson: numFromJson)
  final num outQty;
  @JsonKey(fromJson: numFromJson)
  final num price;
  @JsonKey(fromJson: numFromJson)
  final num total;
  @JsonKey(name: 'running_balance', fromJson: numFromJson)
  final num runningBalance;

  factory CustomerItemMovementModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerItemMovementModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerItemMovementModelToJson(this);
}
