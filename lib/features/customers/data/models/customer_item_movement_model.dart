import 'package:json_annotation/json_annotation.dart';

part 'customer_item_movement_model.g.dart';

@JsonSerializable()
class CustomerItemMovementModel {
  const CustomerItemMovementModel({
    required this.date,
    required this.statement,
    required this.docNumber,
    required this.itemCode,
    required this.itemName,
    required this.inQty,
    required this.outQty,
    required this.price,
    required this.total,
    required this.runningBalance,
  });

  @JsonKey(fromJson: _stringFromJson)
  final String date;
  @JsonKey(fromJson: _stringFromJson)
  final String statement;
  @JsonKey(name: 'doc_number', fromJson: _stringFromJson)
  final String docNumber;
  @JsonKey(name: 'item_code', fromJson: _stringFromJson)
  final String itemCode;
  @JsonKey(name: 'item_name', fromJson: _stringFromJson)
  final String itemName;
  @JsonKey(name: 'in_qty', fromJson: _numFromJson)
  final num inQty;
  @JsonKey(name: 'out_qty', fromJson: _numFromJson)
  final num outQty;
  @JsonKey(fromJson: _numFromJson)
  final num price;
  @JsonKey(fromJson: _numFromJson)
  final num total;
  @JsonKey(name: 'running_balance', fromJson: _numFromJson)
  final num runningBalance;

  factory CustomerItemMovementModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerItemMovementModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerItemMovementModelToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
