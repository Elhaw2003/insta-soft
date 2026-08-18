import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'stock_store_model.g.dart';

@JsonSerializable()
class StockStoreModel {
  const StockStoreModel({required this.code, required this.name});

  @JsonKey(fromJson: stringFromJson)
  final String code;
  @JsonKey(fromJson: stringFromJson)
  final String name;

  factory StockStoreModel.fromJson(Map<String, dynamic> json) =>
      _$StockStoreModelFromJson(json);

  Map<String, dynamic> toJson() => _$StockStoreModelToJson(this);
}
