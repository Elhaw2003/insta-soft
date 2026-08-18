import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';
import 'package:insta_soft_app/features/stores/data/models/inventory_cost_item_model.dart';

part 'inventory_cost_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class InventoryCostResponseModel {
  const InventoryCostResponseModel({
    required this.data,
    required this.meta,
    required this.totals,
  });

  final List<InventoryCostItemModel> data;
  final InventoryCostMetaModel meta;
  final InventoryCostTotalsModel totals;

  factory InventoryCostResponseModel.fromJson(Map<String, dynamic> json) =>
      _$InventoryCostResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$InventoryCostResponseModelToJson(this);
}

@JsonSerializable()
class InventoryCostMetaModel {
  const InventoryCostMetaModel({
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

  factory InventoryCostMetaModel.fromJson(Map<String, dynamic> json) =>
      _$InventoryCostMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$InventoryCostMetaModelToJson(this);
}

@JsonSerializable()
class InventoryCostTotalsModel {
  const InventoryCostTotalsModel({required this.costSum});

  @JsonKey(name: 'cost_sum', fromJson: stringFromJson)
  final String costSum;

  factory InventoryCostTotalsModel.fromJson(Map<String, dynamic> json) =>
      _$InventoryCostTotalsModelFromJson(json);

  Map<String, dynamic> toJson() => _$InventoryCostTotalsModelToJson(this);
}
