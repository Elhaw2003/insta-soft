import 'package:insta_soft_app/core/helpers/json_helpers.dart';
import 'package:json_annotation/json_annotation.dart';

part 'tax_report_model.g.dart';

@JsonSerializable(explicitToJson: true)
class TaxReportResponseModel {
  const TaxReportResponseModel({required this.data});

  final TaxReportModel data;

  factory TaxReportResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TaxReportResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$TaxReportResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class TaxReportModel {
  const TaxReportModel({
    required this.period,
    required this.sales,
    required this.purchases,
    required this.net,
  });

  final TaxReportPeriodModel period;
  final TaxSectionModel sales;
  final TaxSectionModel purchases;
  final TaxNetModel net;

  factory TaxReportModel.fromJson(Map<String, dynamic> json) =>
      _$TaxReportModelFromJson(json);

  Map<String, dynamic> toJson() => _$TaxReportModelToJson(this);
}

@JsonSerializable()
class TaxReportPeriodModel {
  const TaxReportPeriodModel({required this.from, required this.to});

  @JsonKey(fromJson: stringFromJson)
  final String from;
  @JsonKey(fromJson: stringFromJson)
  final String to;

  factory TaxReportPeriodModel.fromJson(Map<String, dynamic> json) =>
      _$TaxReportPeriodModelFromJson(json);

  Map<String, dynamic> toJson() => _$TaxReportPeriodModelToJson(this);
}

@JsonSerializable()
class TaxSectionModel {
  const TaxSectionModel({
    required this.taxableBase,
    required this.nonTaxableBase,
    required this.tax,
    required this.returnsTaxableBase,
    required this.returnsTax,
  });

  @JsonKey(name: 'taxable_base', fromJson: numFromJson)
  final num taxableBase;
  @JsonKey(name: 'non_taxable_base', fromJson: numFromJson)
  final num nonTaxableBase;
  @JsonKey(fromJson: numFromJson)
  final num tax;
  @JsonKey(name: 'returns_taxable_base', fromJson: numFromJson)
  final num returnsTaxableBase;
  @JsonKey(name: 'returns_tax', fromJson: numFromJson)
  final num returnsTax;

  factory TaxSectionModel.fromJson(Map<String, dynamic> json) =>
      _$TaxSectionModelFromJson(json);

  Map<String, dynamic> toJson() => _$TaxSectionModelToJson(this);
}

@JsonSerializable()
class TaxNetModel {
  const TaxNetModel({
    required this.salesTax,
    required this.purchaseTax,
    required this.taxPayable,
  });

  @JsonKey(name: 'sales_tax', fromJson: numFromJson)
  final num salesTax;
  @JsonKey(name: 'purchase_tax', fromJson: numFromJson)
  final num purchaseTax;
  @JsonKey(name: 'tax_payable', fromJson: numFromJson)
  final num taxPayable;

  factory TaxNetModel.fromJson(Map<String, dynamic> json) =>
      _$TaxNetModelFromJson(json);

  Map<String, dynamic> toJson() => _$TaxNetModelToJson(this);
}
