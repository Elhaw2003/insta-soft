import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'store_movement_cost_item_model.g.dart';

@JsonSerializable()
class StoreMovementCostItemModel {
  const StoreMovementCostItemModel({
    required this.itemCode,
    required this.name,
    required this.unit,
    required this.openingQty,
    required this.inQty,
    required this.outQty,
    required this.currentQty,
    required this.openingCost,
    required this.inCost,
    required this.outCost,
    required this.currentCost,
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
  @JsonKey(name: 'opening_cost', fromJson: numFromJson)
  final num openingCost;
  @JsonKey(name: 'in_cost', fromJson: numFromJson)
  final num inCost;
  @JsonKey(name: 'out_cost', fromJson: numFromJson)
  final num outCost;
  @JsonKey(name: 'current_cost', fromJson: numFromJson)
  final num currentCost;

  factory StoreMovementCostItemModel.fromJson(Map<String, dynamic> json) =>
      _$StoreMovementCostItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$StoreMovementCostItemModelToJson(this);
}
