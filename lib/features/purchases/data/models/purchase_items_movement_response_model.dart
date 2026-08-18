import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_item_movement_model.dart';

part 'purchase_items_movement_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PurchaseItemsMovementResponseModel {
  const PurchaseItemsMovementResponseModel({
    required this.data,
    required this.meta,
    required this.totals,
  });

  final List<PurchaseItemMovementModel> data;
  final PurchaseItemsMovementMetaModel meta;
  final PurchaseItemsMovementTotalsModel totals;

  factory PurchaseItemsMovementResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$PurchaseItemsMovementResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PurchaseItemsMovementResponseModelToJson(this);
}

@JsonSerializable()
class PurchaseItemsMovementMetaModel {
  const PurchaseItemsMovementMetaModel({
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

  factory PurchaseItemsMovementMetaModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseItemsMovementMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseItemsMovementMetaModelToJson(this);
}

@JsonSerializable()
class PurchaseItemsMovementTotalsModel {
  const PurchaseItemsMovementTotalsModel({
    required this.qtySum,
    required this.totalSum,
  });

  @JsonKey(name: 'qty_sum', fromJson: numFromJson)
  final num qtySum;
  @JsonKey(name: 'total_sum', fromJson: numFromJson)
  final num totalSum;

  factory PurchaseItemsMovementTotalsModel.fromJson(
    Map<String, dynamic> json,
  ) => _$PurchaseItemsMovementTotalsModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PurchaseItemsMovementTotalsModelToJson(this);
}
