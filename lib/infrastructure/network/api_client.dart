import 'package:revit_mobile/infrastructure/network/response.dart';

abstract class ApiClient {
  Future<Response<T>> get<T>(
    String path, {
    required T Function(dynamic json) fromJson,
    Map<String, dynamic>? queryParameters,
  });

  Future<Response<T>> post<T, B>(
    String path, {
    required B body,
    required T Function(dynamic json) fromJson,
    Map<String, dynamic>? queryParameters,
  });

  Future<Response<T>> put<T, B>(
    String path, {
    required B body,
    required T Function(dynamic json) fromJson,
    Map<String, dynamic>? queryParameters,
  });

  Future<Response<T>> patch<T, B>(
    String path, {
    required B body,
    required T Function(dynamic json) fromJson,
    Map<String, dynamic>? queryParameters,
  });

  Future<Response<T>> delete<T>(
    String path, {
    required T Function(dynamic json) fromJson,
    Map<String, dynamic>? queryParameters,
  });
}
