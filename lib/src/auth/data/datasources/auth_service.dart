import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/src/auth/domain/models/auth_tokens.dart';
import 'package:revit_mobile/src/auth/domain/models/errors/reset_pass_error.dart';
import 'package:revit_mobile/src/auth/domain/models/errors/sign_up_errors.dart';
import 'package:revit_mobile/src/auth/domain/models/request_reset_pass_credentials.dart';
import 'package:revit_mobile/src/auth/domain/models/reset_pass_data.dart';
import 'package:revit_mobile/src/auth/domain/models/sign_up_data.dart';
import 'package:revit_mobile/src/auth/domain/models/login_credentials.dart';
import 'package:revit_mobile/src/auth/domain/models/response/login_response.dart';

class AuthService {
  AuthService(this._apiClient);

  final ApiClient _apiClient;

  Future<LoginResponse> login(LoginCredentials credentials) async {
    final response = await _apiClient.post(
      '/auth/login',
      body: credentials.toJson(),
      fromJson: (json) => LoginResponse.fromJson(json),
    );

    return response.data;
  }

  Future<void> registerUser(SignUpData data) async {
    final _ = await _apiClient.post<Null, Map<String, String?>, ConflictError>(
      '/auth/register',
      body: data.toJson(),
      fromJson: (json) => null,
      fromErrorJson: (json) => ConflictError.fromJson(json),
    );
  }

  Future<void> checkEmailAvailability(String email) async {
    final _ = await _apiClient.get(
      '/auth/email-available',
      fromJson: (_) => null,
      queryParameters: {"email": email},
    );
  }

  Future<void> checkNicknameAvailability(String nickname) async {
    final _ = await _apiClient.get(
      '/auth/nickname-available',
      fromJson: (_) => null,
      queryParameters: {"nickname": nickname},
    );
  }

  Future<void> requestResetPass(RequestResetPassCredentials credentials) async {
    final _ = await _apiClient.post(
      '/auth/password',
      body: credentials.toJson(),
      fromJson: (_) => null,
    );
  }

  Future<void> resetPass(ResetPassData data) async {
    final _ = await _apiClient.patch(
      '/auth/password',
      body: data.toJson(),
      fromJson: (_) => null,
      fromErrorJson: (json) => ResetPassError.fromJson(json),
    );
  }

  Future<AuthTokens> refreshTokens(String refreshToken) async {
    final response = await _apiClient.post(
      '/auth/refresh',
      body: null,
      fromJson: (json) => AuthTokens.fromJson(json),
    );

    return response.data;
  }
}
