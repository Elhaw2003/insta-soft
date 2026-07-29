import 'package:json_annotation/json_annotation.dart';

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

  @JsonKey(name: 'item_code', fromJson: _stringFromJson)
  final String itemCode;
  @JsonKey(fromJson: _stringFromJson)
  final String name;
  @JsonKey(fromJson: _stringFromJson)
  final String unit;
  @JsonKey(fromJson: _numFromJson)
  final num qty;
  @JsonKey(name: 'unit_cost', fromJson: _numFromJson)
  final num unitCost;
  @JsonKey(name: 'total_cost', fromJson: _numFromJson)
  final num totalCost;

  factory InventoryCostItemModel.fromJson(Map<String, dynamic> json) =>
      _$InventoryCostItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$InventoryCostItemModelToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
