import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_net_bucket_model.dart';

part 'sales_net_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class SalesNetResponseModel {
  const SalesNetResponseModel({required this.data});

  final List<SalesNetBucketModel> data;

  factory SalesNetResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SalesNetResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesNetResponseModelToJson(this);
}
