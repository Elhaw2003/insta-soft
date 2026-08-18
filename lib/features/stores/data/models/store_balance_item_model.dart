import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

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

  @JsonKey(name: 'item_code', fromJson: stringFromJson)
  final String itemCode;
  @JsonKey(fromJson: stringFromJson)
  final String name;
  @JsonKey(fromJson: stringFromJson)
  final String unit;
  @JsonKey(name: 'buy_price', fromJson: numFromJson)
  final num buyPrice;
  @JsonKey(fromJson: numFromJson)
  final num balance;
  @JsonKey(fromJson: numFromJson)
  final num cost;

  factory StoreBalanceItemModel.fromJson(Map<String, dynamic> json) =>
      _$StoreBalanceItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$StoreBalanceItemModelToJson(this);
}
