import 'package:dio/dio.dart' as dio;
import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/infrastructure/network/response.dart';

class DioApiClient extends ApiClient {
  final dio.Dio _dio = dio.Dio(
    dio.BaseOptions(baseUrl: const String.fromEnvironment('SERVER_HOST')),
  );

  @override
  Future<Response<T>> get<T>(
    String path, {
    required T Function(dynamic json) fromJson,
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await _dio.get(path, queryParameters: queryParameters);
    return response.toResponse(fromJson);
  }

  @override
  Future<Response<T>> post<T, B>(
    String path, {
    required B body,
    required T Function(dynamic json) fromJson,
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await _dio.post(
      path,
      data: body,
      queryParameters: queryParameters,
    );
    return response.toResponse(fromJson);
  }

  @override
  Future<Response<T>> put<T, B>(
    String path, {
    required B body,
    required T Function(dynamic json) fromJson,
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await _dio.put(
      path,
      data: body,
      queryParameters: queryParameters,
    );
    return response.toResponse(fromJson);
  }

  @override
  Future<Response<T>> patch<T, B>(
    String path, {
    required B body,
    required T Function(dynamic json) fromJson,
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await _dio.patch(
      path,
      data: body,
      queryParameters: queryParameters,
    );
    return response.toResponse(fromJson);
  }

  @override
  Future<Response<T>> delete<T>(
    String path, {
    required T Function(dynamic json) fromJson,
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await _dio.delete(path, queryParameters: queryParameters);
    return response.toResponse(fromJson);
  }
}

extension ToResponse on dio.Response {
  Response<T> toResponse<T>(T Function(dynamic json) fromJson) {
    final T deserializedData = fromJson(data);

    return Response(
      data: deserializedData,
      statusCode: statusCode ?? 0,
      headers: headers.map.map((key, value) => MapEntry(key, value.join(','))),
    );
  }
}
