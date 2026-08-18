import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/installments/data/models/guarantor_model.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'guarantors_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GuarantorsResponseModel {
  const GuarantorsResponseModel({required this.data, required this.meta});

  final List<GuarantorModel> data;
  final GuarantorsMetaModel meta;

  factory GuarantorsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GuarantorsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GuarantorsResponseModelToJson(this);
}

@JsonSerializable()
class GuarantorsMetaModel {
  const GuarantorsMetaModel({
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

  factory GuarantorsMetaModel.fromJson(Map<String, dynamic> json) =>
      _$GuarantorsMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$GuarantorsMetaModelToJson(this);
}
