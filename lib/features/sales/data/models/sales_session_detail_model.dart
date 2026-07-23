import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/features/sales/data/models/sales_session_model.dart';

part 'sales_session_detail_model.g.dart';

@JsonSerializable(explicitToJson: true)
class SalesSessionDetailResponseModel {
  const SalesSessionDetailResponseModel({required this.data});

  final SalesSessionDetailModel data;

  factory SalesSessionDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SalesSessionDetailResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SalesSessionDetailResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class SalesSessionDetailModel {
  const SalesSessionDetailModel({
    required this.session,
    required this.treasuries,
    required this.invoices,
    required this.items,
    required this.totals,
  });

  final SalesSessionModel session;
  final List<SalesSessionTreasuryModel> treasuries;
  final List<SalesSessionInvoiceModel> invoices;
  final List<SalesSessionItemModel> items;
  final SalesSessionDetailTotalsModel totals;

  factory SalesSessionDetailModel.fromJson(Map<String, dynamic> json) =>
      _$SalesSessionDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesSessionDetailModelToJson(this);
}

@JsonSerializable()
class SalesSessionTreasuryModel {
  const SalesSessionTreasuryModel({
    required this.name,
    required this.income,
  });

  @JsonKey(fromJson: _stringFromJson)
  final String name;
  @JsonKey(fromJson: _numFromJson)
  final num income;

  factory SalesSessionTreasuryModel.fromJson(Map<String, dynamic> json) =>
      _$SalesSessionTreasuryModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesSessionTreasuryModelToJson(this);
}

@JsonSerializable()
class SalesSessionInvoiceModel {
  const SalesSessionInvoiceModel({
    required this.invoiceNumber,
    required this.note,
    required this.count,
    required this.total,
  });

  @JsonKey(name: 'invoice_number', fromJson: _stringFromJson)
  final String invoiceNumber;
  @JsonKey(fromJson: _stringFromJson)
  final String note;
  @JsonKey(fromJson: _intFromJson)
  final int count;
  @JsonKey(fromJson: _numFromJson)
  final num total;

  factory SalesSessionInvoiceModel.fromJson(Map<String, dynamic> json) =>
      _$SalesSessionInvoiceModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesSessionInvoiceModelToJson(this);
}

@JsonSerializable()
class SalesSessionItemModel {
  const SalesSessionItemModel({
    required this.name,
    required this.qty,
    required this.total,
  });

  @JsonKey(fromJson: _stringFromJson)
  final String name;
  @JsonKey(fromJson: _numFromJson)
  final num qty;
  @JsonKey(fromJson: _numFromJson)
  final num total;

  factory SalesSessionItemModel.fromJson(Map<String, dynamic> json) =>
      _$SalesSessionItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesSessionItemModelToJson(this);
}

@JsonSerializable()
class SalesSessionDetailTotalsModel {
  const SalesSessionDetailTotalsModel({
    required this.invoicesCount,
    required this.sales,
  });

  @JsonKey(name: 'invoices_count', fromJson: _intFromJson)
  final int invoicesCount;
  @JsonKey(fromJson: _numFromJson)
  final num sales;

  factory SalesSessionDetailTotalsModel.fromJson(Map<String, dynamic> json) =>
      _$SalesSessionDetailTotalsModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesSessionDetailTotalsModelToJson(this);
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
