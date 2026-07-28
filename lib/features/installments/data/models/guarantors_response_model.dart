import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/installments/data/models/guarantor_model.dart';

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

  @JsonKey(name: 'current_page', fromJson: _intFromJson)
  final int currentPage;
  @JsonKey(name: 'last_page', fromJson: _intFromJson)
  final int lastPage;
  @JsonKey(name: 'per_page', fromJson: _intFromJson)
  final int perPage;
  @JsonKey(fromJson: _intFromJson)
  final int total;

  factory GuarantorsMetaModel.fromJson(Map<String, dynamic> json) =>
      _$GuarantorsMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$GuarantorsMetaModelToJson(this);
}

int _intFromJson(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}
