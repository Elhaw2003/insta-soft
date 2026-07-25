// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_net_bucket_model.dart';

PurchaseNetBucketModel _$PurchaseNetBucketModelFromJson(
  Map<String, dynamic> json,
) => PurchaseNetBucketModel(
  bucket: _stringFromJson(json['bucket']),
  label: _stringFromJson(json['label']),
  invoicesCount: _intFromJson(json['invoices_count']),
  total: _numFromJson(json['total']),
  tax: _numFromJson(json['tax']),
  discount: _numFromJson(json['discount']),
  paid: _numFromJson(json['paid']),
  residual: _numFromJson(json['residual']),
  returnsTotal: _nullableNumFromJson(json['returns_total']),
  netTotal: _nullableNumFromJson(json['net_total']),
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
