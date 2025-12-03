// import 'package:apels/app/services/api_services/utils/api_logger.dart';
import 'package:dio/dio.dart';
import 'package:nxtbit_client_application/app/services/api_services/exceptions/dio_exceptions.dart';

class ErrorApiIntercepter extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // ApiLogger.logFailureResponse(err);
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
        throw DeadlineExceededException(
              requestOptions: err.requestOptions,
            ).message ??
            "Connection timeout. Please try again later.";
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        throw DeadlineExceededException(
              requestOptions: err.requestOptions,
            ).message ??
            "Request timeout. Please check your network and try again.";
      case DioExceptionType.badResponse:
        switch (err.response?.statusCode) {
          case 400:
            throw ResponseFromServerException(
                error: err.response!.data["error"] ??
                    "Something went wrong, Please try again.",
                requestOptions: err.requestOptions);
          case 401:
            throw UnauthorizedException(
              requestOptions: err.requestOptions,
              error: err.response!.data["error"] ?? "Unauthorized request",
            );
          case 404:
            throw NotFoundException(
              requestOptions: err.requestOptions,
              error: err.response!.data["error"] ??
                  "Something went wrong, Please try again.",
            );
          case 409:
            throw ConflictException(
                requestOptions: err.requestOptions,
                error: err.response!.data["error"] ??
                    "Something went wrong, Please try again.");
          case 429:
            throw TooManyRequestException(requestOptions: err.requestOptions);
          case 500:
            throw InternalServerErrorException(
                requestOptions: err.requestOptions);
          default:
            throw InternalServerErrorException(
                requestOptions: err.requestOptions);
        }
      case DioExceptionType.cancel:
        throw RequestCancelledException(requestOptions: err.requestOptions);
      case DioExceptionType.unknown:
        throw NoInternetConnectionException(requestOptions: err.requestOptions);
      default:
        throw InternalServerErrorException(requestOptions: err.requestOptions);
    }
  }
}
