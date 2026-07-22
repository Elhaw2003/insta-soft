import 'package:json_annotation/json_annotation.dart';

part 'supplier_balance_model.g.dart';

@JsonSerializable()
class SupplierBalanceModel {
  const SupplierBalanceModel({
    required this.code,
    required this.name,
    required this.balance,
    required this.creditLimit,
    this.address,
    this.phone,
  });

  @JsonKey(fromJson: _stringFromJson)
  final String code;
  @JsonKey(fromJson: _stringFromJson)
  final String name;
  @JsonKey(fromJson: _numFromJson)
  final num balance;
  @JsonKey(name: 'credit_limit', fromJson: _numFromJson)
  final num creditLimit;
  @JsonKey(fromJson: _nullableStringFromJson)
  final String? address;
  @JsonKey(fromJson: _nullableStringFromJson)
  final String? phone;

  factory SupplierBalanceModel.fromJson(Map<String, dynamic> json) =>
      _$SupplierBalanceModelFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierBalanceModelToJson(this);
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
