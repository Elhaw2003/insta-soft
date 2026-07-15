import 'exceptions.dart';
import 'failure.dart';

Failure mapExceptionToFailure(AppException exception) {
  if (exception is AuthException) {
    return AuthFailure(exception.message);
  }

  if (exception is NetworkException) {
    return NetworkFailure(exception.message);
  }

  if (exception is ValidationException) {
    return ValidationFailure(exception.message, exception.fieldErrors);
  }

  if (exception is PermissionException) {
    return PermissionFailure(exception.message);
  }

  if (exception is CacheException) {
    return CacheFailure(exception.message);
  }

  if (exception is StorageException) {
    return StorageFailure(exception.message);
  }

  if (exception is LocationException) {
    return LocationFailure(exception.message);
  }

  if (exception is ServerException) {
    return ServerFailure(exception.message);
  }

  return UnexpectedFailure(exception.message);
}
