import 'package:json_annotation/json_annotation.dart';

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

  @JsonKey(name: 'num', fromJson: _stringFromJson)
  final String sessionNum;
  @JsonKey(fromJson: _stringFromJson)
  final String date;
  @JsonKey(name: 'time_in', fromJson: _stringFromJson)
  final String timeIn;
  @JsonKey(name: 'time_out', fromJson: _stringFromJson)
  final String timeOut;
  @JsonKey(fromJson: _stringFromJson)
  final String user;
  @JsonKey(fromJson: _stringFromJson)
  final String name;
  @JsonKey(name: 'opening_balance', fromJson: _numFromJson)
  final num openingBalance;
  @JsonKey(fromJson: _numFromJson)
  final num total;
  @JsonKey(fromJson: _numFromJson)
  final num pay;

  factory SalesSessionModel.fromJson(Map<String, dynamic> json) =>
      _$SalesSessionModelFromJson(json);

  Map<String, dynamic> toJson() => _$SalesSessionModelToJson(this);
}

String _stringFromJson(dynamic value) => value?.toString() ?? '';

num _numFromJson(dynamic value) {
  if (value is num) return value;
  if (value is String) return num.tryParse(value) ?? 0;
  return 0;
}
