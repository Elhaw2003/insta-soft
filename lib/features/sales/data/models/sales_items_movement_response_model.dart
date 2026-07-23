import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_item_movement_model.dart';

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

  @JsonKey(name: 'current_page', fromJson: _intFromJson)
  final int currentPage;
  @JsonKey(name: 'last_page', fromJson: _intFromJson)
  final int lastPage;
  @JsonKey(name: 'per_page', fromJson: _intFromJson)
  final int perPage;
  @JsonKey(fromJson: _intFromJson)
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

  @JsonKey(name: 'qty_sum', fromJson: _numFromJson)
  final num qtySum;
  @JsonKey(name: 'total_sum', fromJson: _numFromJson)
  final num totalSum;

  factory SalesItemsMovementTotalsModel.fromJson(Map<String, dynamic> json) =>
      _$SalesItemsMovementTotalsModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesItemsMovementTotalsModelToJson(this);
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
