// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tax_report_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TaxReportResponseModel _$TaxReportResponseModelFromJson(
  Map<String, dynamic> json,
) => TaxReportResponseModel(
  data: TaxReportModel.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TaxReportResponseModelToJson(
  TaxReportResponseModel instance,
) => <String, dynamic>{'data': instance.data.toJson()};

TaxReportModel _$TaxReportModelFromJson(Map<String, dynamic> json) =>
    TaxReportModel(
      period: TaxReportPeriodModel.fromJson(
        json['period'] as Map<String, dynamic>,
      ),
      sales: TaxSectionModel.fromJson(json['sales'] as Map<String, dynamic>),
      purchases: TaxSectionModel.fromJson(
        json['purchases'] as Map<String, dynamic>,
      ),
      net: TaxNetModel.fromJson(json['net'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TaxReportModelToJson(TaxReportModel instance) =>
    <String, dynamic>{
      'period': instance.period.toJson(),
      'sales': instance.sales.toJson(),
      'purchases': instance.purchases.toJson(),
      'net': instance.net.toJson(),
    };

TaxReportPeriodModel _$TaxReportPeriodModelFromJson(
  Map<String, dynamic> json,
) => TaxReportPeriodModel(
  from: stringFromJson(json['from']),
  to: stringFromJson(json['to']),
);

Map<String, dynamic> _$TaxReportPeriodModelToJson(
  TaxReportPeriodModel instance,
) => <String, dynamic>{'from': instance.from, 'to': instance.to};

TaxSectionModel _$TaxSectionModelFromJson(Map<String, dynamic> json) =>
    TaxSectionModel(
      taxableBase: numFromJson(json['taxable_base']),
      nonTaxableBase: numFromJson(json['non_taxable_base']),
      tax: numFromJson(json['tax']),
      returnsTaxableBase: numFromJson(json['returns_taxable_base']),
      returnsTax: numFromJson(json['returns_tax']),
    );

Map<String, dynamic> _$TaxSectionModelToJson(TaxSectionModel instance) =>
    <String, dynamic>{
      'taxable_base': instance.taxableBase,
      'non_taxable_base': instance.nonTaxableBase,
      'tax': instance.tax,
      'returns_taxable_base': instance.returnsTaxableBase,
      'returns_tax': instance.returnsTax,
    };

TaxNetModel _$TaxNetModelFromJson(Map<String, dynamic> json) => TaxNetModel(
  salesTax: numFromJson(json['sales_tax']),
  purchaseTax: numFromJson(json['purchase_tax']),
  taxPayable: numFromJson(json['tax_payable']),
);

Map<String, dynamic> _$TaxNetModelToJson(TaxNetModel instance) =>
    <String, dynamic>{
      'sales_tax': instance.salesTax,
      'purchase_tax': instance.purchaseTax,
      'tax_payable': instance.taxPayable,
    };
