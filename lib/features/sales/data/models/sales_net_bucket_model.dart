import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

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

  @JsonKey(fromJson: stringFromJson)
  final String bucket;
  @JsonKey(fromJson: stringFromJson)
  final String label;
  @JsonKey(name: 'invoices_count', fromJson: intFromJson)
  final int invoicesCount;
  @JsonKey(fromJson: numFromJson)
  final num total;
  @JsonKey(fromJson: numFromJson)
  final num tax;
  @JsonKey(fromJson: numFromJson)
  final num discount;
  @JsonKey(fromJson: numFromJson)
  final num paid;
  @JsonKey(fromJson: numFromJson)
  final num residual;
  @JsonKey(name: 'returns_total', fromJson: nullableNumFromJson)
  final num? returnsTotal;
  @JsonKey(name: 'net_total', fromJson: nullableNumFromJson)
  final num? netTotal;

  bool get hasReturnsData => returnsTotal != null || netTotal != null;

  factory SalesNetBucketModel.fromJson(Map<String, dynamic> json) =>
      _$SalesNetBucketModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesNetBucketModelToJson(this);
}
