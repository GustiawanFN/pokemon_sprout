import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_flavor/flutter_flavor.dart';

import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:dio/dio.dart';

var baseURLString = FlavorConfig.instance.variables["baseAPI"];
Dio getDioClient() {
  Dio dio = Dio(
    BaseOptions(
      contentType: 'application/json',
      baseUrl: baseURLString,
      receiveDataWhenStatusError: true,
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      sendTimeout: const Duration(seconds: 60),
    ),
  );
  dio.options.connectTimeout = const Duration(seconds: 60);
  dio.options.receiveTimeout = const Duration(seconds: 60);
  //dio.interceptors.add(AppInterceptors());
  if (kDebugMode) {
    //dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
    dio.interceptors.add(PrettyDioLogger(requestBody: true, requestHeader: true));
  }
  return dio;
}

Future<void> handleListResponse({
  required Future<dynamic> Function() request,
  required Function(dynamic result) onValid,
  required Function({required String errorMessage, int? statusCode, dynamic error}) onFailed,
}) async {
  try {
    final result = await request();
    onValid(result);
  } on DioException catch (e) {
    String errorMessage;
    int? statusCode = e.response?.statusCode;

    if (statusCode == 404) {
      errorMessage = "Pokémon not found";
    } else if (e.response != null && e.response!.data is Map) {
      try {
        final errorJson = e.response!.data as Map<String, dynamic>;

        errorMessage = errorJson['detail'] ?? errorJson['error'] ?? 'Unknown server error. Status: $statusCode';
      } catch (_) {
        errorMessage = 'Server error (Status Code: $statusCode)';
      }
    } else {
      errorMessage = "Check your internet connection or a Timeout occurred.";
    }

    onFailed(errorMessage: errorMessage, statusCode: statusCode, error: e);
  } catch (e) {
    onFailed(errorMessage: "An unexpected data processing error occurred.", error: e);
  }
}
