import 'package:json_annotation/json_annotation.dart';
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

  @JsonKey(name: 'current_page', fromJson: _intFromJson)
  final int currentPage;
  @JsonKey(name: 'last_page', fromJson: _intFromJson)
  final int lastPage;
  @JsonKey(name: 'per_page', fromJson: _intFromJson)
  final int perPage;
  @JsonKey(fromJson: _intFromJson)
  final int total;

  factory PurchaseItemTotalsMetaModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseItemTotalsMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseItemTotalsMetaModelToJson(this);
}

int _intFromJson(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}
