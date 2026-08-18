import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'store_movement_item_model.g.dart';

@JsonSerializable()
class StoreMovementItemModel {
  const StoreMovementItemModel({
    required this.itemCode,
    required this.name,
    required this.unit,
    required this.openingQty,
    required this.inQty,
    required this.outQty,
    required this.currentQty,
  });

  @JsonKey(name: 'item_code', fromJson: stringFromJson)
  final String itemCode;
  @JsonKey(fromJson: stringFromJson)
  final String name;
  @JsonKey(fromJson: stringFromJson)
  final String unit;
  @JsonKey(name: 'opening_qty', fromJson: numFromJson)
  final num openingQty;
  @JsonKey(name: 'in_qty', fromJson: numFromJson)
  final num inQty;
  @JsonKey(name: 'out_qty', fromJson: numFromJson)
  final num outQty;
  @JsonKey(name: 'current_qty', fromJson: numFromJson)
  final num currentQty;

  factory StoreMovementItemModel.fromJson(Map<String, dynamic> json) =>
      _$StoreMovementItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$StoreMovementItemModelToJson(this);
}
