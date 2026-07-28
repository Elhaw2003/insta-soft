import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/stores/data/models/stock_store_model.dart';

part 'stock_stores_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class StockStoresResponseModel {
  const StockStoresResponseModel({required this.data});

  final List<StockStoreModel> data;

  factory StockStoresResponseModel.fromJson(Map<String, dynamic> json) =>
      _$StockStoresResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$StockStoresResponseModelToJson(this);
}
