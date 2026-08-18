import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_item_total_model.dart';

part 'purchase_item_totals_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PurchaseItemTotalsResponseModel {
  const PurchaseItemTotalsResponseModel({
    required this.data,
    required this.meta,
  });

  final List<PurchaseItemTotalModel> data;
  final PurchaseItemTotalsMetaModel meta;

  factory PurchaseItemTotalsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseItemTotalsResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PurchaseItemTotalsResponseModelToJson(this);
}

@JsonSerializable()
class PurchaseItemTotalsMetaModel {
  const PurchaseItemTotalsMetaModel({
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

  factory PurchaseItemTotalsMetaModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseItemTotalsMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseItemTotalsMetaModelToJson(this);
}
