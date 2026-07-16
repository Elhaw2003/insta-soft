import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/features/login/data/models/login_request_model.dart';
import 'package:insta_soft_app/features/login/data/models/login_response_model.dart';

abstract class LoginRepo {
  Future<Either<Failure, LoginResponseModel>> login(
    LoginRequestModel requestModel,
  );
}
