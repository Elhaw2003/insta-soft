import 'package:json_annotation/json_annotation.dart';

part 'item_purchase_total_model.g.dart';

@JsonSerializable()
class ItemPurchaseTotalModel {
  const ItemPurchaseTotalModel({
    required this.itemCode,
    required this.name,
    required this.qty,
    required this.returnQty,
    required this.netQty,
    required this.total,
    required this.returnTotal,
    required this.netTotal,
    this.unit,
  });

  @JsonKey(name: 'item_code', fromJson: _stringFromJson)
  final String itemCode;
  @JsonKey(fromJson: _stringFromJson)
  final String name;
  @JsonKey(fromJson: _nullableStringFromJson)
  final String? unit;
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

  factory ItemPurchaseTotalModel.fromJson(Map<String, dynamic> json) =>
      _$ItemPurchaseTotalModelFromJson(json);

  Map<String, dynamic> toJson() => _$ItemPurchaseTotalModelToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

String? _nullableStringFromJson(dynamic value) {
  if (value == null) return null;
  final text = value.toString();
  return text.isEmpty ? null : text;
}

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
