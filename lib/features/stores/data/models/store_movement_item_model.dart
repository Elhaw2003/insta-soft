import 'package:json_annotation/json_annotation.dart';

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

  factory StoreMovementItemModel.fromJson(Map<String, dynamic> json) =>
      _$StoreMovementItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$StoreMovementItemModelToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
