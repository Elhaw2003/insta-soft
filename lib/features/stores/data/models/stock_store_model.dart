import 'package:json_annotation/json_annotation.dart';

part 'stock_store_model.g.dart';

@JsonSerializable()
class StockStoreModel {
  const StockStoreModel({required this.code, required this.name});

  @JsonKey(fromJson: _stringFromJson)
  final String code;
  @JsonKey(fromJson: _stringFromJson)
  final String name;

  factory StockStoreModel.fromJson(Map<String, dynamic> json) =>
      _$StockStoreModelFromJson(json);

  Map<String, dynamic> toJson() => _$StockStoreModelToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';
