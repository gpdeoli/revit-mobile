import 'package:dio/dio.dart';
import 'package:revit_mobile/src/auth/domain/models/auth_tokens_data.dart';
import 'package:revit_mobile/src/shared/datasource/secure_storage.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._secureStorage, this._dio);

  final SecureStorage _secureStorage;
  final Dio _dio;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final isRefreshEndpoint = options.path.endsWith('/auth/refresh');
    if (isRefreshEndpoint) {
      final String? refreshToken = await _secureStorage.getRefreshToken();
      options.headers['Authorization'] = 'Bearer $refreshToken';

      return handler.next(options);
    }

    final accessToken = await _secureStorage.getAccessToken();
    if (accessToken != null) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }

    return handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final isUnauthorizedError = err.response?.statusCode == 401;
    final isAuthEndpoint = err.requestOptions.path.startsWith('/auth');

    if (isUnauthorizedError && !isAuthEndpoint) {
      try {
        final AuthTokens tokens = await _getNewTokens();
        await _secureStorage.writeTokens(
          tokens.accessToken,
          tokens.refreshToken,
        );

        err.requestOptions.headers['Authorization'] =
            'Bearer ${tokens.accessToken}';

        final Response response = await _dio.fetch(err.requestOptions);
        return handler.resolve(response);
      } on DioException catch (refreshError) {
        await _secureStorage.deleteTokens();
        return handler.next(refreshError);
      }
    }
    return handler.next(err);
  }

  Future<AuthTokens> _getNewTokens() async {
    final response = await _dio.post('/auth/refresh');
    return AuthTokens.fromJson(response.data);
  }
}
