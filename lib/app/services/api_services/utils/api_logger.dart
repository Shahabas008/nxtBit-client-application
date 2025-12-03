import 'dart:developer';

import 'package:dio/dio.dart';

class ApiLogger {
  static logSuccessResponse(Response response) {
    log("======================= API LOG =========================");
    log("[SUCCESS] Api Response -> ${response.data}");
    log("[SUCCESS] Api Request Path -> ${response.requestOptions.path}");
    log("[SUCCESS] Api Request Data -> ${response.requestOptions.data}");
    log("[SUCCESS] Api Response Header -> ${response.headers}");
    log("[SUCCESS] Api Request Header -> ${response.requestOptions.headers}");
  }

  static logFailureResponse(DioException err) {
    log("======================= API LOG =========================");
    if (err.response != null) {
      log("[FAIL] Api Error -> ${err.message}");
      log("[FAIL] Api Response -> ${err.response!.data}");
      log("[FAIL] Api Request Path -> ${err.requestOptions.path}");
      log("[FAIL] Api Request Data -> ${err.requestOptions.data}");
      log("[FAIL] Api Request header -> ${err.requestOptions.headers}");
      log("[FAIL] Api Response Header -> ${err.response!.headers}");
    } else {
      log("[FAIL] Api Error -> ${err.message}");
      log("[FAIL] Api Request Path -> ${err.requestOptions.path}");
      log("[FAIL] Api Request Data -> ${err.requestOptions.data}");
      log("[FAIL] Api Request header -> ${err.requestOptions.headers}");
      log("[FAIL] Api Response Header -> ${err.response!.headers}");
    }
  }
}
