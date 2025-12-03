import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:nxtbit_client_application/app/constants/api_constants.dart';
import 'package:nxtbit_client_application/app/services/api_services/intercepters/error_api_interceter.dart';
import 'package:nxtbit_client_application/app/services/api_services/intercepters/general_api_intercepter.dart';
import 'package:nxtbit_client_application/app/services/api_services/intercepters/profile_api_intercepter.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';

@lazySingleton
class Api {
  final profile = createProfileDio();
  final general = createGeneralDio();
  final dioToken = Dio(BaseOptions(baseUrl: ApiUrls.base));

  Api._internal();

  static final _singleton = Api._internal();
  factory Api() => _singleton;

  /// Function for creating dio instance for calling apis
  /// requires access token
  static Dio createProfileDio() {
    final cookieJar = CookieJar(ignoreExpires: true);
    var dio = Dio(
      BaseOptions(
        baseUrl: ApiUrls.base,
        receiveTimeout: const Duration(seconds: 30),
        connectTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
      ),
    );

    dio.interceptors.addAll([
      CookieManager(cookieJar),
      ProfileApiIntercepter(),
      ErrorApiIntercepter(),
      PrettyDioLogger(
        requestBody: true,
        filter: (options, args) {
          return !args.isResponse || !args.hasUint8ListData;
        },
      ),
    ]);

    return dio;
  }

  /// Function for creating dio instance for calling apis
  /// not requires access token
  static Dio createGeneralDio() {
    var dio = Dio(
      BaseOptions(
        headers: {'Content-Type': 'application/json'},
        baseUrl: ApiUrls.base,
        receiveTimeout: const Duration(seconds: 30),
        connectTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
      ),
    );
    dio.interceptors.addAll([
      GeneralApiIntercepter(),
      ErrorApiIntercepter(),
      PrettyDioLogger(
        requestBody: true,
        filter: (options, args) {
          return !args.isResponse || !args.hasUint8ListData;
        },
      ),
    ]);
    return dio;
  }
}
