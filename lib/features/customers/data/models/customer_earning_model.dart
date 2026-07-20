import 'package:json_annotation/json_annotation.dart';

part 'customer_earning_model.g.dart';

@JsonSerializable()
class CustomerEarningModel {
  const CustomerEarningModel({
    required this.code,
    required this.name,
    required this.profit,
    this.address,
    this.phone,
  });

  @JsonKey(fromJson: _stringFromJson)
  final String code;
  @JsonKey(fromJson: _stringFromJson)
  final String name;
  @JsonKey(fromJson: _numFromJson)
  final num profit;
  @JsonKey(fromJson: _nullableStringFromJson)
  final String? address;
  @JsonKey(fromJson: _nullableStringFromJson)
  final String? phone;

  factory CustomerEarningModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerEarningModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerEarningModelToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

String? _nullableStringFromJson(dynamic value) {
  if (value == null) return null;
  final text = value.toString().trim();
  return text.isEmpty ? null : text;
}

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
