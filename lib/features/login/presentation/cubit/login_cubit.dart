import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insta_soft_app/features/login/data/models/login_request_model.dart';
import 'package:insta_soft_app/features/login/data/repo/login_repo.dart';
import 'package:insta_soft_app/features/login/presentation/cubit/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._loginRepo) : super(const LoginInitial());

  final LoginRepo _loginRepo;

  Future<void> login(LoginRequestModel requestModel) async {
    emit(const LoginLoading());

    final result = await _loginRepo.login(requestModel);
    result.fold(
      (failure) => emit(LoginFailure(failure.message)),
      (responseModel) => emit(LoginSuccess(responseModel)),
    );
  }
}
