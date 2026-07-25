import 'package:json_annotation/json_annotation.dart';

part 'purchase_invoice_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PurchaseInvoiceModel {
  const PurchaseInvoiceModel({
    required this.invoiceNumber,
    required this.accountName,
    required this.date,
    required this.beforeTotal,
    required this.discount,
    required this.tax,
    required this.total,
    this.items = const [],
  });

  @JsonKey(name: 'invoice_number', fromJson: _stringFromJson)
  final String invoiceNumber;
  @JsonKey(name: 'account_name', fromJson: _stringFromJson)
  final String accountName;
  @JsonKey(fromJson: _stringFromJson)
  final String date;
  @JsonKey(name: 'before_total', fromJson: _numFromJson)
  final num beforeTotal;
  @JsonKey(fromJson: _numFromJson)
  final num discount;
  @JsonKey(fromJson: _numFromJson)
  final num tax;
  @JsonKey(fromJson: _numFromJson)
  final num total;
  @JsonKey(fromJson: _itemsFromJson)
  final List<PurchaseInvoiceItemModel> items;

  factory PurchaseInvoiceModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseInvoiceModelFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseInvoiceModelToJson(this);
}

@JsonSerializable()
class PurchaseInvoiceItemModel {
  const PurchaseInvoiceItemModel({
    required this.name,
    required this.qty,
    required this.price,
  });

  @JsonKey(fromJson: _stringFromJson)
  final String name;
  @JsonKey(fromJson: _numFromJson)
  final num qty;
  @JsonKey(fromJson: _numFromJson)
  final num price;

  num get lineTotal => qty * price;

  factory PurchaseInvoiceItemModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseInvoiceItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseInvoiceItemModelToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}

List<PurchaseInvoiceItemModel> _itemsFromJson(dynamic value) {
  if (value is! List) return const [];
  return value
      .whereType<Map>()
      .map(
        (item) => PurchaseInvoiceItemModel.fromJson(
          Map<String, dynamic>.from(item),
        ),
      )
      .toList();
}
