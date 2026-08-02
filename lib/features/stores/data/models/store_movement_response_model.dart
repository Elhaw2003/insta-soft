import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/stores/data/models/store_movement_item_model.dart';

part 'store_movement_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class StoreMovementResponseModel {
  const StoreMovementResponseModel({
    required this.data,
    required this.meta,
  });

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

  @JsonKey(name: 'current_page', fromJson: _intFromJson)
  final int currentPage;
  @JsonKey(name: 'last_page', fromJson: _intFromJson)
  final int lastPage;
  @JsonKey(name: 'per_page', fromJson: _intFromJson)
  final int perPage;
  @JsonKey(fromJson: _intFromJson)
  final int total;

  factory StoreMovementMetaModel.fromJson(Map<String, dynamic> json) =>
      _$StoreMovementMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$StoreMovementMetaModelToJson(this);
}

int _intFromJson(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}
