import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:insta_soft_app/core/networking/api_consumer.dart';
import 'package:insta_soft_app/core/networking/dio_consumer.dart';
import 'package:insta_soft_app/core/networking/dio_factory.dart';
import 'package:insta_soft_app/core/networking/internet_checker/network_info.dart';
import 'package:insta_soft_app/core/networking/internet_checker/network_info_impl.dart';
import 'package:insta_soft_app/core/helper/cash/secure_storage_caching.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

final sl = GetIt.instance;

Future<void> initiateGetIt() async {
  sl.registerLazySingleton<FlutterSecureStorage>(() => FlutterSecureStorage());

  sl.registerLazySingleton<SecureStorageCaching>(
    () => SecureStorageCaching(sl<FlutterSecureStorage>()),
  );

  sl.registerLazySingleton<ApiConsumer>(
    () => DioConsumer(dio: sl<Dio>(), networkInfo: sl<NetworkInfo>()),
  );
  sl.registerLazySingleton<Dio>(() => DioFactory.createDio());
  // sl.registerLazySingleton<ApiInterceptor>(() => ApiInterceptor());
  sl.registerLazySingleton<InternetConnection>(() => InternetConnection());
  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(sl<InternetConnection>()),
  );
}
