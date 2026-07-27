import 'package:equatable/equatable.dart';
import 'package:insta_soft_app/features/auth/data/models/login_response_model.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoginLoading extends AuthState {
  const AuthLoginLoading();
}

class AuthLoginSuccess extends AuthState {
  const AuthLoginSuccess(this.responseModel);

  final LoginResponseModel responseModel;

  @override
  List<Object?> get props => [responseModel];
}

class AuthLoginFailure extends AuthState {
  const AuthLoginFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class AuthLogoutLoading extends AuthState {
  const AuthLogoutLoading();
}

class AuthLogoutSuccess extends AuthState {
  const AuthLogoutSuccess(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class AuthLogoutFailure extends AuthState {
  const AuthLogoutFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
