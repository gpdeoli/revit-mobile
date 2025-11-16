import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/src/auth/data/entities/auth_tokens_data.dart';
import 'package:revit_mobile/src/auth/domain/models/errors/sign_up_errors.dart';
import 'package:revit_mobile/src/auth/domain/models/sign_up_data.dart';
import 'package:revit_mobile/src/auth/domain/models/user_credentials.dart';

class AuthService {
  AuthService(this._apiClient);

  final ApiClient _apiClient;

  Future<AuthTokensData> login(UserCredentials credentials) async {
    final response = await _apiClient.post(
      '/auth/login',
      body: credentials.toJson(),
      fromJson: (json) => AuthTokensData.fromJson(json),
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
}
