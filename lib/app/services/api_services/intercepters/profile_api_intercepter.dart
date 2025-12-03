// import 'package:apels/app/constants/api_constants.dart';
// import 'package:apels/app/services/api_services/utils/api_logger.dart';
// import 'package:apels/app/services/api_services/utils/api_logger.dart';
import 'package:dio/dio.dart';
import 'package:nxtbit_client_application/app/services/local_storage_service.dart';

class ProfileApiIntercepter extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    super.onRequest(options, handler);
    try {
      String? cookie = LocalStorage.getString("setCookie");
      if (cookie == null) {
        handler.reject(DioException(requestOptions: options), true);
      } else {
        options.headers['Cookie'] = cookie;
        // options.headers['tokenvalid'] = ApiTokens.validToken;
        options.headers["Accept"] = "application/json";
        options.headers["Content-Type"] = "application/json";
        handler.next(options);
      }
    } on StateError {
      /// Do nothing.
    } catch (e) {
      handler.reject(DioException(requestOptions: options), true);
    }
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    super.onResponse(response, handler);
    // ApiLogger.logSuccessResponse(response);
  }
}
