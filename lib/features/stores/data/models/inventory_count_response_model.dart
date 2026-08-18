import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';
import 'package:insta_soft_app/features/stores/data/models/inventory_item_model.dart';

part 'inventory_count_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class InventoryCountResponseModel {
  const InventoryCountResponseModel({required this.data, required this.meta});

  final List<InventoryItemModel> data;
  final InventoryCountMetaModel meta;

  factory InventoryCountResponseModel.fromJson(Map<String, dynamic> json) =>
      _$InventoryCountResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$InventoryCountResponseModelToJson(this);
}

@JsonSerializable()
class InventoryCountMetaModel {
  const InventoryCountMetaModel({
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

  factory InventoryCountMetaModel.fromJson(Map<String, dynamic> json) =>
      _$InventoryCountMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$InventoryCountMetaModelToJson(this);
}
