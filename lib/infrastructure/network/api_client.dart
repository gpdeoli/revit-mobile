import 'package:revit_mobile/infrastructure/network/response.dart';

abstract class ApiClient {
  Future<Response<T>> get<T, E>(
    String path, {
    required T Function(dynamic json) fromJson,
    E Function(dynamic json)? fromErrorJson,
    Map<String, dynamic>? queryParameters,
  });

  Future<Response<T>> post<T, B, E>(
    String path, {
    required B body,
    required T Function(dynamic json) fromJson,
    E Function(dynamic json)? fromErrorJson,
    Map<String, dynamic>? queryParameters,
  });

  Future<Response<T>> put<T, B, E>(
    String path, {
    required B body,
    required T Function(dynamic json) fromJson,
    E Function(dynamic json)? fromErrorJson,
    Map<String, dynamic>? queryParameters,
  });

  Future<Response<T>> patch<T, B, E>(
    String path, {
    required B body,
    required T Function(dynamic json) fromJson,
    E Function(dynamic json)? fromErrorJson,
    Map<String, dynamic>? queryParameters,
  });

  Future<Response<T>> delete<T, E>(
    String path, {
    required T Function(dynamic json) fromJson,
    E Function(dynamic json)? fromErrorJson,
    Map<String, dynamic>? queryParameters,
  });
}
