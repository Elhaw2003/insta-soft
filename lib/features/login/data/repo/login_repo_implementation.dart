import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/exceptions.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/core/errors/failure_mapper.dart';
import 'package:insta_soft_app/core/helper/cache/secure_storage_caching.dart';
import 'package:insta_soft_app/core/networking/api_consumer.dart';
import 'package:insta_soft_app/core/networking/end_points.dart';
import 'package:insta_soft_app/features/login/data/models/login_request_model.dart';
import 'package:insta_soft_app/features/login/data/models/login_response_model.dart';
import 'package:insta_soft_app/features/login/data/repo/login_repo.dart';

class LoginRepoImplementation implements LoginRepo {
  LoginRepoImplementation({
    required this.apiConsumer,
    required this.secureStorageCaching,
  });

  final ApiConsumer apiConsumer;
  final SecureStorageCaching secureStorageCaching;

  @override
  Future<Either<Failure, LoginResponseModel>> login(
    LoginRequestModel requestModel,
  ) async {
    try {
      final response = await apiConsumer.post(
        EndPoints.login,
        data: requestModel.toJson(),
      );

      if (response is! Map) {
        throw ServerException('استجابة تسجيل الدخول غير صحيحة');
      }

      final responseMap = Map<String, dynamic>.from(response);
      final data = responseMap['data'];
      if (data is! Map) {
        throw ServerException('بيانات تسجيل الدخول غير مكتملة');
      }
      final loginResponseModel = LoginResponseModel.fromJson(
        data as Map<String, dynamic>,
      );
      await secureStorageCaching.saveToken(loginResponseModel.token);
      return Right(loginResponseModel);
    } on AppException catch (exception) {
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      return Left(UnexpectedFailure(error.toString()));
    }
  }
}
