import 'package:json_annotation/json_annotation.dart';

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

  @JsonKey(name: 'item_code', fromJson: _stringFromJson)
  final String itemCode;
  @JsonKey(fromJson: _stringFromJson)
  final String name;
  @JsonKey(fromJson: _stringFromJson)
  final String unit;
  @JsonKey(name: 'opening_qty', fromJson: _numFromJson)
  final num openingQty;
  @JsonKey(name: 'in_qty', fromJson: _numFromJson)
  final num inQty;
  @JsonKey(name: 'out_qty', fromJson: _numFromJson)
  final num outQty;
  @JsonKey(name: 'current_qty', fromJson: _numFromJson)
  final num currentQty;
  @JsonKey(name: 'opening_cost', fromJson: _numFromJson)
  final num openingCost;
  @JsonKey(name: 'in_cost', fromJson: _numFromJson)
  final num inCost;
  @JsonKey(name: 'out_cost', fromJson: _numFromJson)
  final num outCost;
  @JsonKey(name: 'current_cost', fromJson: _numFromJson)
  final num currentCost;

  factory StoreMovementCostItemModel.fromJson(Map<String, dynamic> json) =>
      _$StoreMovementCostItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$StoreMovementCostItemModelToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
