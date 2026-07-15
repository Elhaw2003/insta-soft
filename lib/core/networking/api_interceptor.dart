import 'package:dio/dio.dart';
import 'package:insta_soft_app/core/di.dart';
import 'package:insta_soft_app/core/helper/cash/secure_storage_caching.dart';

class ApiInterceptor extends Interceptor {
  final SecureStorageCaching secureStorage = sl<SecureStorageCaching>();
  ApiInterceptor();
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await secureStorage.getToken(); // SecureStorage

    if (token != null && token.isNotEmpty) {
      options.headers["Authorization"] = "Bearer $token";

      ////////////////////////////////////////////////////////////////////////////////////

      /// language for app
      //   final lang = ""; // CacheHelper.getLanguage();
      //   options.headers['Accept-Language'] = lang;

      /////////////////////////////////////////////////////////////////////////////////////

      /// device type
      /// Platform.operatingSystem نقدر نجيب نوع الجهاز من خلال الكود دا
      /// options.headers['Platform'] =  Platform.operatingSystem; نبعت نوع الجهاز لل api من خلال داا  (device_info_plus: this packadge for more info about device)
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // if (err.response?.statusCode == 401) {
    //   final accessToken = "";

    //   /// SecureStorage
    //   final refreshToken = "";

    //   /// SecureStorage

    //   if (refreshToken == null) {
    //     handler.next(err);
    //     return;
    //   } else {
    //     final response = await Dio().post(
    //       '/refresh-token',
    //       data: {'refreshToken': refreshToken},
    //     );
    //     final newAccessToken = response.data["accessToken"];
    //     final newrefreshToken = response.data["refreshToken"];
    //     // await SecureStorageHelper.instance.saveTokens( واحفظ ال رجع فوق دا

    //     final reqeustOptions = err
    //         .requestOptions; // بقوله هات الطلب القديم ال اتسبب في ان يبان ال 401

    //     reqeustOptions.headers["Authorization"] = "Bearer $newAccessToken";

    //     /// اعمل اعاده للطلب من جديد
    //     final retryResponse = await Dio().fetch(reqeustOptions);

    handler.next(err);
  }
}
