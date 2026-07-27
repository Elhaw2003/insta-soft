import 'package:json_annotation/json_annotation.dart';

part 'login_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class LoginResponseModel {
  const LoginResponseModel({
    required this.token,
    required this.tokenType,
    required this.user,
  });

  final String token;
  @JsonKey(name: 'token_type')
  final String tokenType;
  final LoginUserModel user;

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseModelToJson(this);
}

@JsonSerializable()
class LoginUserModel {
  const LoginUserModel({
    required this.userCode,
    required this.userName,
    required this.userPower,
  });

  @JsonKey(name: 'user_code', fromJson: _intFromJson)
  final int userCode;
  @JsonKey(name: 'user_name')
  final String userName;
  @JsonKey(name: 'user_power', fromJson: _intFromJson)
  final int userPower;

  factory LoginUserModel.fromJson(Map<String, dynamic> json) =>
      _$LoginUserModelFromJson(json);

  Map<String, dynamic> toJson() => _$LoginUserModelToJson(this);
}

int _intFromJson(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.parse(value);
  throw FormatException('Cannot parse int from: $value');
}
