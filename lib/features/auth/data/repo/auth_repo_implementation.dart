import 'package:dartz/dartz.dart';
import 'package:insta_soft_app/core/errors/exceptions.dart';
import 'package:insta_soft_app/core/errors/failure.dart';
import 'package:insta_soft_app/core/errors/failure_mapper.dart';
import 'package:insta_soft_app/core/helper/cache/secure_storage_caching.dart';
import 'package:insta_soft_app/core/networking/api_consumer.dart';
import 'package:insta_soft_app/core/networking/end_points.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';
import 'package:insta_soft_app/features/auth/data/repo/auth_repo.dart';
import 'package:insta_soft_app/features/auth/data/models/login_request_model.dart';
import 'package:insta_soft_app/features/auth/data/models/login_response_model.dart';
import 'package:insta_soft_app/features/accounts/data/local/accounts_local_data_source.dart';
import 'package:insta_soft_app/features/customers/data/local/customer_balances_local_data_source.dart';
import 'package:insta_soft_app/features/installments/data/local/installments_local_data_source.dart';
import 'package:insta_soft_app/features/purchases/data/local/purchases_local_data_source.dart';
import 'package:insta_soft_app/features/sales/data/local/sales_local_data_source.dart';
import 'package:insta_soft_app/features/suppliers/data/local/supplier_balances_local_data_source.dart';

class AuthRepoImplementation implements AuthRepo {
  AuthRepoImplementation({
    required this.apiConsumer,
    required this.secureStorageCaching,
    required this.customerBalancesLocalDataSource,
    required this.supplierBalancesLocalDataSource,
    required this.salesLocalDataSource,
    required this.purchasesLocalDataSource,
    required this.accountsLocalDataSource,
    required this.installmentsLocalDataSource,
  });

  final ApiConsumer apiConsumer;
  final SecureStorageCaching secureStorageCaching;
  final CustomerBalancesLocalDataSource customerBalancesLocalDataSource;
  final SupplierBalancesLocalDataSource supplierBalancesLocalDataSource;
  final SalesLocalDataSource salesLocalDataSource;
  final PurchasesLocalDataSource purchasesLocalDataSource;
  final AccountsLocalDataSource accountsLocalDataSource;
  final InstallmentsLocalDataSource installmentsLocalDataSource;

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
        throw ServerException(AppStrings.invalidLoginResponse);
      }

      final responseMap = Map<String, dynamic>.from(response);
      final data = responseMap['data'];
      if (data is! Map) {
        throw ServerException(AppStrings.incompleteLoginData);
      }

      final loginResponseModel = LoginResponseModel.fromJson(
        Map<String, dynamic>.from(data),
      );
      await secureStorageCaching.saveToken(loginResponseModel.token);
      return Right(loginResponseModel);
    } on AppException catch (exception) {
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      return Left(UnexpectedFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> logout() async {
    try {
      final response = await apiConsumer.post(EndPoints.logout, data: {});

      if (response is! Map) {
        throw ServerException(AppStrings.invalidLogoutResponse);
      }

      final responseMap = Map<String, dynamic>.from(response);
      final message = responseMap['message']?.toString();
      if (message == null || message.isEmpty) {
        throw ServerException(AppStrings.invalidLogoutResponse);
      }

      await secureStorageCaching.deleteToken();
      await customerBalancesLocalDataSource.clearCustomerBalancesCache();
      await supplierBalancesLocalDataSource.clearSupplierBalancesCache();
      await salesLocalDataSource.clearSalesCache();
      await purchasesLocalDataSource.clearPurchasesCache();
      await accountsLocalDataSource.clearAccountsCache();
      await installmentsLocalDataSource.clearInstallmentsCache();
      return Right(message);
    } on AppException catch (exception) {
      return Left(mapExceptionToFailure(exception));
    } catch (error) {
      return Left(UnexpectedFailure(error.toString()));
    }
  }
}
