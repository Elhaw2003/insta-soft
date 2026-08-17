import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:insta_soft_app/core/helper/cache/secure_storage_caching.dart';
import 'package:insta_soft_app/core/helper/cache/shared_prefs_caching.dart';
import 'package:insta_soft_app/core/networking/api_consumer.dart';
import 'package:insta_soft_app/core/networking/api_interceptor.dart';
import 'package:insta_soft_app/core/networking/dio_consumer.dart';
import 'package:insta_soft_app/core/networking/dio_factory.dart';
import 'package:insta_soft_app/core/networking/internet_checker/network_info.dart';
import 'package:insta_soft_app/core/networking/internet_checker/network_info_impl.dart';
import 'package:insta_soft_app/features/accounts/data/local/accounts_local_data_source.dart';
import 'package:insta_soft_app/features/accounts/data/repo/accounts_repo.dart';
import 'package:insta_soft_app/features/accounts/data/repo/accounts_repo_implementation.dart';
import 'package:insta_soft_app/features/accounts/presentation/cubit/accounts_cubit.dart';
import 'package:insta_soft_app/features/auth/data/repo/auth_repo.dart';
import 'package:insta_soft_app/features/auth/data/repo/auth_repo_implementation.dart';
import 'package:insta_soft_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:insta_soft_app/features/customers/data/local/customer_balances_local_data_source.dart';
import 'package:insta_soft_app/features/customers/data/repo/customer_balances_repo.dart';
import 'package:insta_soft_app/features/customers/data/repo/customer_balances_repo_implementation.dart';
import 'package:insta_soft_app/features/customers/presentation/cubit/customer_balances_cubit.dart';
import 'package:insta_soft_app/features/home/data/repo/home_repo.dart';
import 'package:insta_soft_app/features/home/data/repo/home_repo_implementation.dart';
import 'package:insta_soft_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:insta_soft_app/features/installments/data/local/installments_local_data_source.dart';
import 'package:insta_soft_app/features/installments/data/repo/installments_repo.dart';
import 'package:insta_soft_app/features/installments/data/repo/installments_repo_implementation.dart';
import 'package:insta_soft_app/features/installments/presentation/cubit/installments_cubit.dart';
import 'package:insta_soft_app/features/purchases/data/local/purchases_local_data_source.dart';
import 'package:insta_soft_app/features/purchases/data/repo/purchases_repo.dart';
import 'package:insta_soft_app/features/purchases/data/repo/purchases_repo_implementation.dart';
import 'package:insta_soft_app/features/purchases/presentation/cubit/purchases_cubit.dart';
import 'package:insta_soft_app/features/sales/data/local/sales_local_data_source.dart';
import 'package:insta_soft_app/features/sales/data/repo/sales_repo.dart';
import 'package:insta_soft_app/features/sales/data/repo/sales_repo_implementation.dart';
import 'package:insta_soft_app/features/sales/presentation/cubit/sales_cubit.dart';
import 'package:insta_soft_app/features/stores/data/repo/stores_repo.dart';
import 'package:insta_soft_app/features/stores/data/repo/stores_repo_implementation.dart';
import 'package:insta_soft_app/features/stores/presentation/cubit/stores_cubit.dart';
import 'package:insta_soft_app/features/suppliers/data/local/supplier_balances_local_data_source.dart';
import 'package:insta_soft_app/features/suppliers/data/repo/supplier_balances_repo.dart';
import 'package:insta_soft_app/features/suppliers/data/repo/supplier_balances_repo_implementation.dart';
import 'package:insta_soft_app/features/suppliers/presentation/cubit/supplier_balances_cubit.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> initiateGetIt() async {
  // Storage
  sl.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(),
  );
  sl.registerLazySingleton<SecureStorageCaching>(
    () => SecureStorageCaching(sl()),
  );
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);
  sl.registerLazySingleton<SharedPrefsCaching>(
    () => SharedPrefsCaching(sl()),
  );
  sl.registerLazySingleton<CustomerBalancesLocalDataSource>(
    () => CustomerBalancesLocalDataSource(sl()),
  );
  sl.registerLazySingleton<SupplierBalancesLocalDataSource>(
    () => SupplierBalancesLocalDataSource(sl()),
  );
  sl.registerLazySingleton<SalesLocalDataSource>(
    () => SalesLocalDataSource(sl()),
  );
  sl.registerLazySingleton<PurchasesLocalDataSource>(
    () => PurchasesLocalDataSource(sl()),
  );
  sl.registerLazySingleton<AccountsLocalDataSource>(
    () => AccountsLocalDataSource(sl()),
  );
  sl.registerLazySingleton<InstallmentsLocalDataSource>(
    () => InstallmentsLocalDataSource(sl()),
  );

  // Network check
  sl.registerLazySingleton<InternetConnection>(() => InternetConnection());
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  // Dio
  sl.registerLazySingleton<ApiInterceptor>(() => ApiInterceptor(sl()));
  sl.registerLazySingleton<Dio>(() => DioFactory.createDio(sl()));
  sl.registerLazySingleton<ApiConsumer>(
    () => DioConsumer(dio: sl(), networkInfo: sl()),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepo>(
    () => AuthRepoImplementation(
      apiConsumer: sl(),
      secureStorageCaching: sl(),
      customerBalancesLocalDataSource: sl(),
      supplierBalancesLocalDataSource: sl(),
      salesLocalDataSource: sl(),
      purchasesLocalDataSource: sl(),
      accountsLocalDataSource: sl(),
      installmentsLocalDataSource: sl(),
    ),
  );
  sl.registerLazySingleton<HomeRepo>(
    () => HomeRepoImplementation(apiConsumer: sl()),
  );
  sl.registerLazySingleton<CustomerBalancesRepo>(
    () => CustomerBalancesRepoImplementation(
      apiConsumer: sl(),
      localDataSource: sl(),
    ),
  );
  sl.registerLazySingleton<SupplierBalancesRepo>(
    () => SupplierBalancesRepoImplementation(
      apiConsumer: sl(),
      localDataSource: sl(),
    ),
  );
  sl.registerLazySingleton<SalesRepo>(
    () => SalesRepoImplementation(
      apiConsumer: sl(),
      localDataSource: sl(),
    ),
  );
  sl.registerLazySingleton<PurchasesRepo>(
    () => PurchasesRepoImplementation(
      apiConsumer: sl(),
      localDataSource: sl(),
    ),
  );
  sl.registerLazySingleton<AccountsRepo>(
    () => AccountsRepoImplementation(
      apiConsumer: sl(),
      localDataSource: sl(),
    ),
  );
  sl.registerLazySingleton<InstallmentsRepo>(
    () => InstallmentsRepoImplementation(
      apiConsumer: sl(),
      localDataSource: sl(),
    ),
  );
  sl.registerLazySingleton<StoresRepo>(
    () => StoresRepoImplementation(apiConsumer: sl()),
  );

  // Cubits
  sl.registerFactory(() => AuthCubit(sl()));
  sl.registerFactory(() => HomeCubit(sl()));
  sl.registerFactory(() => CustomerBalancesCubit(sl()));
  sl.registerFactory(() => SupplierBalancesCubit(sl()));
  sl.registerFactory(() => SalesCubit(sl()));
  sl.registerFactory(() => PurchasesCubit(sl()));
  sl.registerFactory(() => AccountsCubit(sl()));
  sl.registerFactory(() => InstallmentsCubit(sl()));
  sl.registerFactory(() => StoresCubit(sl()));
}
