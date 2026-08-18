import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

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

  @JsonKey(name: 'item_code', fromJson: stringFromJson)
  final String itemCode;
  @JsonKey(fromJson: stringFromJson)
  final String name;
  @JsonKey(fromJson: stringFromJson)
  final String unit;
  @JsonKey(fromJson: numFromJson)
  final num qty;
  @JsonKey(name: 'return_qty', fromJson: numFromJson)
  final num returnQty;
  @JsonKey(name: 'net_qty', fromJson: numFromJson)
  final num netQty;
  @JsonKey(fromJson: numFromJson)
  final num total;
  @JsonKey(name: 'return_total', fromJson: numFromJson)
  final num returnTotal;
  @JsonKey(name: 'net_total', fromJson: numFromJson)
  final num netTotal;

  factory PurchaseItemTotalModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseItemTotalModelFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseItemTotalModelToJson(this);
}
