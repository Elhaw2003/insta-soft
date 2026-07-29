import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/stores/data/models/store_balance_item_model.dart';

part 'store_balance_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class StoreBalanceResponseModel {
  const StoreBalanceResponseModel({
    required this.data,
    required this.meta,
  });

  final List<StoreBalanceItemModel> data;
  final StoreBalanceMetaModel meta;

  factory StoreBalanceResponseModel.fromJson(Map<String, dynamic> json) =>
      _$StoreBalanceResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$StoreBalanceResponseModelToJson(this);
}

@JsonSerializable()
class StoreBalanceMetaModel {
  const StoreBalanceMetaModel({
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

  factory StoreBalanceMetaModel.fromJson(Map<String, dynamic> json) =>
      _$StoreBalanceMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$StoreBalanceMetaModelToJson(this);
}

int _intFromJson(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}
