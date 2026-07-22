import 'package:json_annotation/json_annotation.dart';

part 'sales_net_bucket_model.g.dart';

@JsonSerializable()
class SalesNetBucketModel {
  const SalesNetBucketModel({
    required this.bucket,
    required this.label,
    required this.invoicesCount,
    required this.total,
    required this.tax,
    required this.discount,
    required this.paid,
    required this.residual,
    this.returnsTotal,
    this.netTotal,
  });

  @JsonKey(fromJson: _stringFromJson)
  final String bucket;
  @JsonKey(fromJson: _stringFromJson)
  final String label;
  @JsonKey(name: 'invoices_count', fromJson: _intFromJson)
  final int invoicesCount;
  @JsonKey(fromJson: _numFromJson)
  final num total;
  @JsonKey(fromJson: _numFromJson)
  final num tax;
  @JsonKey(fromJson: _numFromJson)
  final num discount;
  @JsonKey(fromJson: _numFromJson)
  final num paid;
  @JsonKey(fromJson: _numFromJson)
  final num residual;
  @JsonKey(name: 'returns_total', fromJson: _nullableNumFromJson)
  final num? returnsTotal;
  @JsonKey(name: 'net_total', fromJson: _nullableNumFromJson)
  final num? netTotal;

  bool get hasReturnsData => returnsTotal != null || netTotal != null;

  factory SalesNetBucketModel.fromJson(Map<String, dynamic> json) =>
      _$SalesNetBucketModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesNetBucketModelToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

int _intFromJson(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}

num? _nullableNumFromJson(dynamic value) {
  if (value == null) return null;
  if (value is num) return value;
  if (value is String) return num.tryParse(value);
  return null;
}
