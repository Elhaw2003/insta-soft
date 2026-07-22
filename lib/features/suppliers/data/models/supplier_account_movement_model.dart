import 'package:json_annotation/json_annotation.dart';

part 'supplier_account_movement_model.g.dart';

@JsonSerializable()
class SupplierAccountMovementModel {
  const SupplierAccountMovementModel({
    required this.date,
    required this.debit,
    required this.credit,
    required this.runningBalance,
  });

  @JsonKey(fromJson: _stringFromJson)
  final String date;
  @JsonKey(fromJson: _numFromJson)
  final num debit;
  @JsonKey(fromJson: _numFromJson)
  final num credit;
  @JsonKey(name: 'running_balance', fromJson: _numFromJson)
  final num runningBalance;

  factory SupplierAccountMovementModel.fromJson(Map<String, dynamic> json) =>
      _$SupplierAccountMovementModelFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierAccountMovementModelToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
