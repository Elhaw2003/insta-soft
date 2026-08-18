import 'package:json_annotation/json_annotation.dart';
import 'package:insta_soft_app/core/helpers/json_helpers.dart';

part 'login_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class LoginResponseModel {
  const LoginResponseModel({
    required this.token,
    required this.tokenType,
    required this.user,
  });

  @JsonKey(fromJson: stringFromJson)
  final String token;
  @JsonKey(name: 'token_type', fromJson: stringFromJson)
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

  @JsonKey(name: 'user_code', fromJson: intFromJson)
  final int userCode;
  @JsonKey(name: 'user_name', fromJson: stringFromJson)
  final String userName;
  @JsonKey(name: 'user_power', fromJson: intFromJson)
  final int userPower;

  factory LoginUserModel.fromJson(Map<String, dynamic> json) =>
      _$LoginUserModelFromJson(json);

  Map<String, dynamic> toJson() => _$LoginUserModelToJson(this);
}
