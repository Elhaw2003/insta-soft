import 'package:json_annotation/json_annotation.dart';

part 'purchase_item_total_model.g.dart';

@JsonSerializable()
class PurchaseItemTotalModel {
  const PurchaseItemTotalModel({
    required this.itemCode,
    required this.name,
    required this.unit,
    required this.qty,
    required this.returnQty,
    required this.netQty,
    required this.total,
    required this.returnTotal,
    required this.netTotal,
  });

  @JsonKey(name: 'item_code', fromJson: _stringFromJson)
  final String itemCode;
  @JsonKey(fromJson: _stringFromJson)
  final String name;
  @JsonKey(fromJson: _stringFromJson)
  final String unit;
  @JsonKey(fromJson: _numFromJson)
  final num qty;
  @JsonKey(name: 'return_qty', fromJson: _numFromJson)
  final num returnQty;
  @JsonKey(name: 'net_qty', fromJson: _numFromJson)
  final num netQty;
  @JsonKey(fromJson: _numFromJson)
  final num total;
  @JsonKey(name: 'return_total', fromJson: _numFromJson)
  final num returnTotal;
  @JsonKey(name: 'net_total', fromJson: _numFromJson)
  final num netTotal;

  factory PurchaseItemTotalModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseItemTotalModelFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseItemTotalModelToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
