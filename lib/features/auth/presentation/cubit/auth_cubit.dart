import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/features/auth/data/repo/auth_repo.dart';
import 'package:insta_soft_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:insta_soft_app/features/auth/data/models/login_request_model.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._authRepo) : super(const AuthInitial());

  final AuthRepo _authRepo;

  Future<void> login(LoginRequestModel requestModel) async {
    emit(const AuthLoginLoading());

    final result = await _authRepo.login(requestModel);
    result.fold(
      (failure) => emit(AuthLoginFailure(failure.message)),
      (responseModel) => emit(AuthLoginSuccess(responseModel)),
    );
  }

  Future<void> logout() async {
    emit(const AuthLogoutLoading());

    final result = await _authRepo.logout();
    result.fold(
      (failure) => emit(AuthLogoutFailure(failure.message)),
      (message) => emit(AuthLogoutSuccess(message)),
    );
  }
}
