import 'package:revit_mobile/infrastructure/network/request_exception.dart';
import 'package:revit_mobile/src/auth/data/datasources/auth_service.dart';
import 'package:revit_mobile/src/auth/domain/models/errors/identifiers_check_error.dart';
import 'package:revit_mobile/src/auth/domain/models/errors/login_errors.dart';
import 'package:revit_mobile/src/auth/domain/models/errors/request_reset_pass_error.dart';
import 'package:revit_mobile/src/auth/domain/models/errors/reset_pass_error.dart';
import 'package:revit_mobile/src/auth/domain/models/request_reset_pass_credentials.dart';
import 'package:revit_mobile/src/auth/domain/models/reset_pass_data.dart';
import 'package:revit_mobile/src/auth/domain/models/sign_up_data.dart';
import 'package:revit_mobile/src/auth/domain/models/errors/sign_up_errors.dart';
import 'package:revit_mobile/src/auth/domain/models/login_credentials.dart';
import 'package:revit_mobile/src/auth/domain/repositories/auth_repository.dart';
import 'package:revit_mobile/src/shared/datasource/secure_storage.dart';
import 'package:revit_mobile/src/utils/result.dart';

class RemoAuthRepository extends IAuthRepository {
  RemoAuthRepository(this._authService, this._secureStorage);

  final AuthService _authService;
  final SecureStorage _secureStorage;

  @override
  Future<Result<void, LoginErrors>> login(LoginCredentials credentials) async {
    try {
      final loginResponse = await _authService.login(credentials);
      await _secureStorage.writeTokens(
        loginResponse.tokens.accessToken,
        loginResponse.tokens.refreshToken,
        id: loginResponse.id,
        profilePicUrl: loginResponse.profilePicUrl,
        name: loginResponse.name,
        nickname: loginResponse.nickname,
      );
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
      final error = e.error;
      if (e.statusCode == 409 && error != null) {
        return Result.failure(SignUpError.conflict(details: error.details));
      }
      return Result.failure(SignUpError.serverError());
    } catch (e) {
      return Result.failure(SignUpError.unknown());
    }
  }

  @override
  Future<Result<void, IdentifiersCheckError>> checkEmailAvailability(
    String email,
  ) async {
    try {
      final _ = await _authService.checkEmailAvailability(email);
      return Result.success(null);
    } on RequestException catch (e) {
      if (e.statusCode == 409) {
        return Result.failure(IdentifiersCheckError.conflict);
      }
      return Result.failure(IdentifiersCheckError.serverErrror);
    } catch (_) {
      return Result.failure(IdentifiersCheckError.unknown);
    }
  }

  @override
  Future<Result<void, IdentifiersCheckError>> checkNicknameAvailability(
    String nickname,
  ) async {
    try {
      final _ = await _authService.checkNicknameAvailability(nickname);
      return Result.success(null);
    } on RequestException catch (e) {
      if (e.statusCode == 409) {
        return Result.failure(IdentifiersCheckError.conflict);
      }
      return Result.failure(IdentifiersCheckError.serverErrror);
    } catch (_) {
      return Result.failure(IdentifiersCheckError.unknown);
    }
  }

  @override
  Future<Result<void, RequestResetPassError>> requestResetPass(
    RequestResetPassCredentials credentials,
  ) async {
    try {
      final _ = await _authService.requestResetPass(credentials);
      return Result.success(null);
    } on RequestException catch (_) {
      return Result.failure(RequestResetPassError.serverError);
    } catch (_) {
      return Result.failure(RequestResetPassError.unknown);
    }
  }

  @override
  Future<Result<void, ResetPassError>> resetPass(ResetPassData data) async {
    try {
      final _ = await _authService.resetPass(data);
      return Result.success(null);
    } on RequestException<ResetPassError> catch (e) {
      final error = e.error;
      if (error != null) {
        return Result.failure(error);
      }
      return Result.failure(ResetPassError.serverError());
    } catch (_) {
      return Result.failure(ResetPassError.unknown());
    }
  }
}
