import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'guarantor_model.g.dart';

@JsonSerializable()
class GuarantorModel {
  const GuarantorModel({
    required this.guarantorName,
    required this.guarantorCode,
    required this.contractsCount,
    required this.finalSum,
    required this.paidSum,
    required this.balanceDueSum,
  });

  @JsonKey(name: 'guarantor_name', fromJson: stringFromJson)
  final String guarantorName;
  @JsonKey(name: 'guarantor_code', fromJson: stringFromJson)
  final String guarantorCode;
  @JsonKey(name: 'contracts_count', fromJson: intFromJson)
  final int contractsCount;
  @JsonKey(name: 'final_sum', fromJson: numFromJson)
  final num finalSum;
  @JsonKey(name: 'paid_sum', fromJson: numFromJson)
  final num paidSum;
  @JsonKey(name: 'balance_due_sum', fromJson: numFromJson)
  final num balanceDueSum;

  factory GuarantorModel.fromJson(Map<String, dynamic> json) =>
      _$GuarantorModelFromJson(json);

  Map<String, dynamic> toJson() => _$GuarantorModelToJson(this);
}
