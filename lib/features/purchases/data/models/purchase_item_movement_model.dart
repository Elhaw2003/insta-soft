import 'package:json_annotation/json_annotation.dart';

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

  @JsonKey(name: 'invoice_number', fromJson: _stringFromJson)
  final String invoiceNumber;
  @JsonKey(name: 'item_name', fromJson: _stringFromJson)
  final String itemName;
  @JsonKey(fromJson: _stringFromJson)
  final String unit;
  @JsonKey(fromJson: _numFromJson)
  final num qty;
  @JsonKey(fromJson: _numFromJson)
  final num price;
  @JsonKey(fromJson: _numFromJson)
  final num total;
  @JsonKey(fromJson: _stringFromJson)
  final String date;

  factory PurchaseItemMovementModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseItemMovementModelFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseItemMovementModelToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
