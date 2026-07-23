import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/purchases/data/models/purchase_net_bucket_model.dart';

part 'purchase_net_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PurchaseNetResponseModel {
  const PurchaseNetResponseModel({required this.data});

  final List<PurchaseNetBucketModel> data;

  factory PurchaseNetResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseNetResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseNetResponseModelToJson(this);
}
