import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'purchase_item_movement_model.g.dart';

@JsonSerializable()
class PurchaseItemMovementModel {
  const PurchaseItemMovementModel({
    required this.invoiceNumber,
    required this.itemName,
    required this.unit,
    required this.qty,
    required this.price,
    required this.total,
    required this.date,
  });

  @JsonKey(name: 'invoice_number', fromJson: stringFromJson)
  final String invoiceNumber;
  @JsonKey(name: 'item_name', fromJson: stringFromJson)
  final String itemName;
  @JsonKey(fromJson: stringFromJson)
  final String unit;
  @JsonKey(fromJson: numFromJson)
  final num qty;
  @JsonKey(fromJson: numFromJson)
  final num price;
  @JsonKey(fromJson: numFromJson)
  final num total;
  @JsonKey(fromJson: stringFromJson)
  final String date;

  factory PurchaseItemMovementModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseItemMovementModelFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseItemMovementModelToJson(this);
}
