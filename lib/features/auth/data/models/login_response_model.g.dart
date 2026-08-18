// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginResponseModel _$LoginResponseModelFromJson(Map<String, dynamic> json) =>
    LoginResponseModel(
      token: stringFromJson(json['token']),
      tokenType: stringFromJson(json['token_type']),
      user: LoginUserModel.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoginResponseModelToJson(LoginResponseModel instance) =>
    <String, dynamic>{
      'token': instance.token,
      'token_type': instance.tokenType,
      'user': instance.user.toJson(),
    };

LoginUserModel _$LoginUserModelFromJson(Map<String, dynamic> json) =>
    LoginUserModel(
      userCode: intFromJson(json['user_code']),
      userName: stringFromJson(json['user_name']),
      userPower: intFromJson(json['user_power']),
    );

Map<String, dynamic> _$LoginUserModelToJson(LoginUserModel instance) =>
    <String, dynamic>{
      'user_code': instance.userCode,
      'user_name': instance.userName,
      'user_power': instance.userPower,
    };
