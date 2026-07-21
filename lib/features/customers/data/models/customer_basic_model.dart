import 'package:json_annotation/json_annotation.dart';

part 'customer_basic_model.g.dart';

@JsonSerializable()
class CustomerBasicModel {
  const CustomerBasicModel({
    required this.code,
    required this.name,
    this.address,
    this.phone,
  });

  @JsonKey(fromJson: _stringFromJson)
  final String code;
  @JsonKey(fromJson: _stringFromJson)
  final String name;
  @JsonKey(fromJson: _nullableStringFromJson)
  final String? address;
  @JsonKey(fromJson: _nullableStringFromJson)
  final String? phone;

  factory CustomerBasicModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerBasicModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerBasicModelToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

String? _nullableStringFromJson(dynamic value) {
  if (value == null) return null;
  final text = value.toString().trim();
  return text.isEmpty ? null : text;
}
