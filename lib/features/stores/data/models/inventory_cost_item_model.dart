import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'inventory_cost_item_model.g.dart';

@JsonSerializable()
class InventoryCostItemModel {
  const InventoryCostItemModel({
    required this.itemCode,
    required this.name,
    required this.unit,
    required this.qty,
    required this.unitCost,
    required this.totalCost,
  });

  @JsonKey(name: 'item_code', fromJson: stringFromJson)
  final String itemCode;
  @JsonKey(fromJson: stringFromJson)
  final String name;
  @JsonKey(fromJson: stringFromJson)
  final String unit;
  @JsonKey(fromJson: numFromJson)
  final num qty;
  @JsonKey(name: 'unit_cost', fromJson: numFromJson)
  final num unitCost;
  @JsonKey(name: 'total_cost', fromJson: numFromJson)
  final num totalCost;

  factory InventoryCostItemModel.fromJson(Map<String, dynamic> json) =>
      _$InventoryCostItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$InventoryCostItemModelToJson(this);
}
