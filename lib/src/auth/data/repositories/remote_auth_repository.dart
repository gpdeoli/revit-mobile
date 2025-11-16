import 'package:revit_mobile/infrastructure/network/request_exception.dart';
import 'package:revit_mobile/src/auth/data/datasources/auth_service.dart';
import 'package:revit_mobile/src/auth/domain/models/errors/login_errors.dart';
import 'package:revit_mobile/src/auth/domain/models/sign_up_data.dart';
import 'package:revit_mobile/src/auth/domain/models/errors/sign_up_errors.dart';
import 'package:revit_mobile/src/auth/domain/models/user_credentials.dart';
import 'package:revit_mobile/src/auth/domain/repositories/auth_repository.dart';
import 'package:revit_mobile/src/core/datasource/secure_storage.dart';
import 'package:revit_mobile/src/utils/result.dart';

class RemoAuthRepository extends IAuthRepository {
  RemoAuthRepository(this._authService, this._secureStorage);

  final AuthService _authService;
  final SecureStorage _secureStorage;

  @override
  Future<Result<void, LoginErrors>> login(UserCredentials credentials) async {
    try {
      final tokens = await _authService.login(credentials);
      await _secureStorage.writeTokens(tokens.accessToken, tokens.refreshToken);
      return Result.success(null);
    } on RequestException catch (err) {
      return _returnFailure(err.statusCode);
    } catch (_) {
      return Result.failure(LoginErrors.unknowknError);
    }
  }

  Result<void, LoginErrors> _returnFailure(int status) {
    if (status == 401) {
      return Result.failure(LoginErrors.unauthorized);
    } else {
      return Result.failure(LoginErrors.serverError);
    }
  }

  @override
  Future<Result<void, SignUpError>> signUp(SignUpData data) async {
    try {
      final _ = await _authService.registerUser(data);
      return Result.success(null);
    } on RequestException<ConflictError> catch (e) {
      if (e.statusCode == 409 && e.error != null) {
        return Result.failure(SignUpError.conflict(details: e.error!.details));
      }
      return Result.failure(SignUpError.serverError());
    } catch (e) {
      return Result.failure(SignUpError.unknown());
    }
  }
}
