import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';
import 'package:insta_soft_app/features/stores/data/models/item_purchase_total_model.dart';

part 'item_purchase_totals_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ItemPurchaseTotalsResponseModel {
  const ItemPurchaseTotalsResponseModel({
    required this.data,
    required this.meta,
  });

  final List<ItemPurchaseTotalModel> data;
  final ItemPurchaseTotalsMetaModel meta;

  factory ItemPurchaseTotalsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ItemPurchaseTotalsResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ItemPurchaseTotalsResponseModelToJson(this);
}

@JsonSerializable()
class ItemPurchaseTotalsMetaModel {
  const ItemPurchaseTotalsMetaModel({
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

  factory ItemPurchaseTotalsMetaModel.fromJson(Map<String, dynamic> json) =>
      _$ItemPurchaseTotalsMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$ItemPurchaseTotalsMetaModelToJson(this);
}
