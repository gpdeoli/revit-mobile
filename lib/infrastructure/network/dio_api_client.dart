import 'package:dio/dio.dart' as dio;
import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/infrastructure/network/auth_interceptor.dart';
import 'package:revit_mobile/infrastructure/network/request_exception.dart';
import 'package:revit_mobile/infrastructure/network/response.dart';

class DioApiClient extends ApiClient {
  DioApiClient(this._dio, {required AuthInterceptor authInterceptor}) {
    _dio.interceptors.add(authInterceptor);
  }

  final dio.Dio _dio;

  @override
  Future<Response<T>> get<T, E>(
    String path, {
    required T Function(dynamic json) fromJson,
    E Function(dynamic json)? fromErrorJson,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParameters);
      return response.toResponse(fromJson);
    } on dio.DioException catch (err) {
      print("error on GET operation DIO EXCEPTION: ${err.response?.data}");
      throw err.toRequestException<E>(fromErrorJson);
    } catch (err) {
      print("error on GET operation: $err");
      throw Exception("error on GET operation");
    }
  }

  @override
  Future<Response<T>> post<T, B, E>(
    String path, {
    required B body,
    required T Function(dynamic json) fromJson,
    E Function(dynamic json)? fromErrorJson,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: body,
        queryParameters: queryParameters,
      );
      return response.toResponse(fromJson);
    } on dio.DioException catch (err) {
      print("error on POST operation DIO EXCEPTION: ${err.response?.data}");
      throw err.toRequestException(fromErrorJson);
    } catch (err) {
      print("error on POST operation: $err");
      throw Exception("error on POST operation");
    }
  }

  @override
  Future<Response<T>> put<T, B, E>(
    String path, {
    required B body,
    required T Function(dynamic json) fromJson,
    E Function(dynamic json)? fromErrorJson,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.put(
        path,
        data: body,
        queryParameters: queryParameters,
      );
      return response.toResponse(fromJson);
    } on dio.DioException catch (err) {
      throw err.toRequestException(fromErrorJson);
    } catch (err) {
      throw Exception("error on PUT operation");
    }
  }

  @override
  Future<Response<T>> patch<T, B, E>(
    String path, {
    required B body,
    required T Function(dynamic json) fromJson,
    E Function(dynamic json)? fromErrorJson,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.patch(
        path,
        data: body,
        queryParameters: queryParameters,
      );
      return response.toResponse(fromJson);
    } on dio.DioException catch (err) {
      throw err.toRequestException(fromErrorJson);
    } catch (err) {
      throw Exception("error on PATCH operation");
    }
  }

  @override
  Future<Response<T>> delete<T, E>(
    String path, {
    required T Function(dynamic json) fromJson,
    E Function(dynamic json)? fromErrorJson,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.delete(
        path,
        queryParameters: queryParameters,
      );
      return response.toResponse(fromJson);
    } on dio.DioException catch (err) {
      throw err.toRequestException(fromErrorJson);
    } catch (err) {
      throw Exception("error on DELETE operation");
    }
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

extension DioExceptionMapper on dio.DioException {
  RequestException<E> toRequestException<E>(
    E Function(dynamic json)? fromErrorJson,
  ) {
    dynamic errorData;

    if (response?.data != null) {
      if (fromErrorJson != null) {
        try {
          errorData = fromErrorJson(response!.data);
        } catch (parseError) {
          errorData = null;
        }
      } else {
        errorData = response!.data;
      }
    } else {
      errorData = null;
    }

    return RequestException<E>(
      statusCode: response?.statusCode ?? 0,
      error: errorData,
    );
  }
}
