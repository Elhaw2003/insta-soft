import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_item_movement_model.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'sales_items_movement_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class SalesItemsMovementResponseModel {
  const SalesItemsMovementResponseModel({
    required this.data,
    required this.meta,
    required this.totals,
  });

  final List<SalesItemMovementModel> data;
  final SalesItemsMovementMetaModel meta;
  final SalesItemsMovementTotalsModel totals;

  factory SalesItemsMovementResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SalesItemsMovementResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SalesItemsMovementResponseModelToJson(this);
}

@JsonSerializable()
class SalesItemsMovementMetaModel {
  const SalesItemsMovementMetaModel({
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
  });

  @JsonKey(name: 'current_page', fromJson: intFromJson)
  final int currentPage;
  @JsonKey(name: 'last_page', fromJson: intFromJson)
  final int lastPage;
  @JsonKey(name: 'per_page', fromJson: intFromJson)
  final int perPage;
  @JsonKey(fromJson: intFromJson)
  final int total;

  factory SalesItemsMovementMetaModel.fromJson(Map<String, dynamic> json) =>
      _$SalesItemsMovementMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesItemsMovementMetaModelToJson(this);
}

@JsonSerializable()
class SalesItemsMovementTotalsModel {
  const SalesItemsMovementTotalsModel({
    required this.qtySum,
    required this.totalSum,
  });

  @JsonKey(name: 'qty_sum', fromJson: numFromJson)
  final num qtySum;
  @JsonKey(name: 'total_sum', fromJson: numFromJson)
  final num totalSum;

  factory SalesItemsMovementTotalsModel.fromJson(Map<String, dynamic> json) =>
      _$SalesItemsMovementTotalsModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesItemsMovementTotalsModelToJson(this);
}
