import 'package:json_annotation/json_annotation.dart';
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

  factory PurchaseItemsMovementResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseItemsMovementResponseModelFromJson(json);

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

  @JsonKey(name: 'current_page', fromJson: _intFromJson)
  final int currentPage;
  @JsonKey(name: 'last_page', fromJson: _intFromJson)
  final int lastPage;
  @JsonKey(name: 'per_page', fromJson: _intFromJson)
  final int perPage;
  @JsonKey(fromJson: _intFromJson)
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

  @JsonKey(name: 'qty_sum', fromJson: _numFromJson)
  final num qtySum;
  @JsonKey(name: 'total_sum', fromJson: _numFromJson)
  final num totalSum;

  factory PurchaseItemsMovementTotalsModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseItemsMovementTotalsModelFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseItemsMovementTotalsModelToJson(this);
}

int _intFromJson(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
