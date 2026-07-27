// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tax_report_model.dart';

TaxReportResponseModel _$TaxReportResponseModelFromJson(
  Map<String, dynamic> json,
) => TaxReportResponseModel(
  data: TaxReportModel.fromJson(
    Map<String, dynamic>.from(json['data'] as Map? ?? const {}),
  ),
);

Map<String, dynamic> _$TaxReportResponseModelToJson(
  TaxReportResponseModel instance,
) => <String, dynamic>{
  'data': instance.data.toJson(),
};

TaxReportModel _$TaxReportModelFromJson(Map<String, dynamic> json) =>
    TaxReportModel(
      period: TaxReportPeriodModel.fromJson(
        Map<String, dynamic>.from(json['period'] as Map? ?? const {}),
      ),
      sales: TaxSectionModel.fromJson(
        Map<String, dynamic>.from(json['sales'] as Map? ?? const {}),
      ),
      purchases: TaxSectionModel.fromJson(
        Map<String, dynamic>.from(json['purchases'] as Map? ?? const {}),
      ),
      net: TaxNetModel.fromJson(
        Map<String, dynamic>.from(json['net'] as Map? ?? const {}),
      ),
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
  from: _stringFromJson(json['from']),
  to: _stringFromJson(json['to']),
);

Map<String, dynamic> _$TaxReportPeriodModelToJson(
  TaxReportPeriodModel instance,
) => <String, dynamic>{
  'from': instance.from,
  'to': instance.to,
};

TaxSectionModel _$TaxSectionModelFromJson(Map<String, dynamic> json) =>
    TaxSectionModel(
      taxableBase: _numFromJson(json['taxable_base']),
      nonTaxableBase: _numFromJson(json['non_taxable_base']),
      tax: _numFromJson(json['tax']),
      returnsTaxableBase: _numFromJson(json['returns_taxable_base']),
      returnsTax: _numFromJson(json['returns_tax']),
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
  salesTax: _numFromJson(json['sales_tax']),
  purchaseTax: _numFromJson(json['purchase_tax']),
  taxPayable: _numFromJson(json['tax_payable']),
);

Map<String, dynamic> _$TaxNetModelToJson(TaxNetModel instance) =>
    <String, dynamic>{
      'sales_tax': instance.salesTax,
      'purchase_tax': instance.purchaseTax,
      'tax_payable': instance.taxPayable,
    };
