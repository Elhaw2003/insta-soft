import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'sales_session_model.g.dart';

@JsonSerializable()
class SalesSessionModel {
  const SalesSessionModel({
    required this.sessionNum,
    required this.date,
    required this.timeIn,
    required this.timeOut,
    required this.user,
    required this.name,
    required this.openingBalance,
    required this.total,
    required this.pay,
  });

  @JsonKey(name: 'num', fromJson: stringFromJson)
  final String sessionNum;
  @JsonKey(fromJson: stringFromJson)
  final String date;
  @JsonKey(name: 'time_in', fromJson: stringFromJson)
  final String timeIn;
  @JsonKey(name: 'time_out', fromJson: stringFromJson)
  final String timeOut;
  @JsonKey(fromJson: stringFromJson)
  final String user;
  @JsonKey(fromJson: stringFromJson)
  final String name;
  @JsonKey(name: 'opening_balance', fromJson: numFromJson)
  final num openingBalance;
  @JsonKey(fromJson: numFromJson)
  final num total;
  @JsonKey(fromJson: numFromJson)
  final num pay;

  factory SalesSessionModel.fromJson(Map<String, dynamic> json) =>
      _$SalesSessionModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesSessionModelToJson(this);
}
