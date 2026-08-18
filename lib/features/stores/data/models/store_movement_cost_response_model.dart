import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';
import 'package:insta_soft_app/features/stores/data/models/store_movement_cost_item_model.dart';

part 'store_movement_cost_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class StoreMovementCostResponseModel {
  const StoreMovementCostResponseModel({
    required this.data,
    required this.meta,
    required this.totals,
  });

  final List<StoreMovementCostItemModel> data;
  final StoreMovementCostMetaModel meta;
  final StoreMovementCostTotalsModel totals;

  factory StoreMovementCostResponseModel.fromJson(Map<String, dynamic> json) =>
      _$StoreMovementCostResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$StoreMovementCostResponseModelToJson(this);
}

@JsonSerializable()
class StoreMovementCostMetaModel {
  const StoreMovementCostMetaModel({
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

  factory StoreMovementCostMetaModel.fromJson(Map<String, dynamic> json) =>
      _$StoreMovementCostMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$StoreMovementCostMetaModelToJson(this);
}

@JsonSerializable()
class StoreMovementCostTotalsModel {
  const StoreMovementCostTotalsModel({required this.costSum});

  @JsonKey(name: 'cost_sum', fromJson: stringFromJson)
  final String costSum;

  factory StoreMovementCostTotalsModel.fromJson(Map<String, dynamic> json) =>
      _$StoreMovementCostTotalsModelFromJson(json);

  Map<String, dynamic> toJson() => _$StoreMovementCostTotalsModelToJson(this);
}
