import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';
import 'package:insta_soft_app/features/stores/data/models/item_sales_total_model.dart';

part 'item_sales_totals_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ItemSalesTotalsResponseModel {
  const ItemSalesTotalsResponseModel({required this.data, required this.meta});

  final List<ItemSalesTotalModel> data;
  final ItemSalesTotalsMetaModel meta;

  factory ItemSalesTotalsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ItemSalesTotalsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ItemSalesTotalsResponseModelToJson(this);
}

@JsonSerializable()
class ItemSalesTotalsMetaModel {
  const ItemSalesTotalsMetaModel({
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

  factory ItemSalesTotalsMetaModel.fromJson(Map<String, dynamic> json) =>
      _$ItemSalesTotalsMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$ItemSalesTotalsMetaModelToJson(this);
}
