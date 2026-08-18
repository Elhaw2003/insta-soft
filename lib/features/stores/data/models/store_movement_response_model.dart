import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';
import 'package:insta_soft_app/features/stores/data/models/store_movement_item_model.dart';

part 'store_movement_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class StoreMovementResponseModel {
  const StoreMovementResponseModel({required this.data, required this.meta});

  final List<StoreMovementItemModel> data;
  final StoreMovementMetaModel meta;

  factory StoreMovementResponseModel.fromJson(Map<String, dynamic> json) =>
      _$StoreMovementResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$StoreMovementResponseModelToJson(this);
}

@JsonSerializable()
class StoreMovementMetaModel {
  const StoreMovementMetaModel({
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

  factory StoreMovementMetaModel.fromJson(Map<String, dynamic> json) =>
      _$StoreMovementMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$StoreMovementMetaModelToJson(this);
}
