import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class DioClient {
  final Dio _dio;

  DioClient({Dio? dio}) : _dio = dio ?? Dio() {
    _dio.options
      ..baseUrl = 'https://www.freetogame.com/api'
      ..connectTimeout = const Duration(seconds: 15)
      ..receiveTimeout = const Duration(seconds: 15)
      ..headers = {'Accept': 'application/json'};
    if (kDebugMode) {
      _dio.interceptors.add(
        LogInterceptor(
          requestHeader: false,
          responseHeader: false,
          logPrint: (object) => debugPrint('[DIO] $object'),
        ),
      );
    }
  }

  Future<Response<dynamic>> get(String path, {Map<String, dynamic>? query}) {
    return _dio.get<dynamic>(path, queryParameters: query);
  }

  static String errorMessage(Object error) {
    if (error is! DioException) return 'Terjadi kesalahan. Silakan coba lagi.';
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Waktu koneksi habis. Periksa internet kamu.';
      case DioExceptionType.connectionError:
        return 'Gagal terhubung ke server. Pastikan perangkat terhubung ke internet.';
      case DioExceptionType.badResponse:
        return 'Server bermasalah (kode ${error.response?.statusCode}).';
      default:
        return 'Gangguan koneksi. Silakan coba lagi.';
    }
  }
}
