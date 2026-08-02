import 'package:json_annotation/json_annotation.dart';

part 'store_balance_item_model.g.dart';

@JsonSerializable()
class StoreBalanceItemModel {
  const StoreBalanceItemModel({
    required this.itemCode,
    required this.name,
    required this.unit,
    required this.buyPrice,
    required this.balance,
    required this.cost,
  });

  @JsonKey(name: 'item_code', fromJson: _stringFromJson)
  final String itemCode;
  @JsonKey(fromJson: _stringFromJson)
  final String name;
  @JsonKey(fromJson: _stringFromJson)
  final String unit;
  @JsonKey(name: 'buy_price', fromJson: _numFromJson)
  final num buyPrice;
  @JsonKey(fromJson: _numFromJson)
  final num balance;
  @JsonKey(fromJson: _numFromJson)
  final num cost;

  factory StoreBalanceItemModel.fromJson(Map<String, dynamic> json) =>
      _$StoreBalanceItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$StoreBalanceItemModelToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
