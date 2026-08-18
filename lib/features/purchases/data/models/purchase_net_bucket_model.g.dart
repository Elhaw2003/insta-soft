// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_net_bucket_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PurchaseNetBucketModel _$PurchaseNetBucketModelFromJson(
  Map<String, dynamic> json,
) => PurchaseNetBucketModel(
  bucket: stringFromJson(json['bucket']),
  label: stringFromJson(json['label']),
  invoicesCount: intFromJson(json['invoices_count']),
  total: numFromJson(json['total']),
  tax: numFromJson(json['tax']),
  discount: numFromJson(json['discount']),
  paid: numFromJson(json['paid']),
  residual: numFromJson(json['residual']),
  returnsTotal: nullableNumFromJson(json['returns_total']),
  netTotal: nullableNumFromJson(json['net_total']),
);

Map<String, dynamic> _$PurchaseNetBucketModelToJson(
  PurchaseNetBucketModel instance,
) => <String, dynamic>{
  'bucket': instance.bucket,
  'label': instance.label,
  'invoices_count': instance.invoicesCount,
  'total': instance.total,
  'tax': instance.tax,
  'discount': instance.discount,
  'paid': instance.paid,
  'residual': instance.residual,
  'returns_total': instance.returnsTotal,
  'net_total': instance.netTotal,
};
