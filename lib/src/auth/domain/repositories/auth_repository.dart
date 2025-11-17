import 'package:revit_mobile/src/auth/domain/models/errors/identifiers_check_error.dart';
import 'package:revit_mobile/src/auth/domain/models/errors/login_errors.dart';
import 'package:revit_mobile/src/auth/domain/models/errors/request_reset_pass_error.dart';
import 'package:revit_mobile/src/auth/domain/models/errors/reset_pass_error.dart';
import 'package:revit_mobile/src/auth/domain/models/errors/sign_up_errors.dart';
import 'package:revit_mobile/src/auth/domain/models/request_reset_pass_credentials.dart';
import 'package:revit_mobile/src/auth/domain/models/reset_pass_data.dart';
import 'package:revit_mobile/src/auth/domain/models/sign_up_data.dart';
import 'package:revit_mobile/src/auth/domain/models/login_credentials.dart';
import 'package:revit_mobile/src/utils/result.dart';

abstract class IAuthRepository {
  const IAuthRepository();

  Future<Result<void, LoginErrors>> login(LoginCredentials credentials);
  Future<Result<void, SignUpError>> signUp(SignUpData data);
  Future<Result<void, IdentifiersCheckError>> checkEmailAvailability(
    String email,
  );
  Future<Result<void, IdentifiersCheckError>> checkNicknameAvailability(
    String nickname,
  );
  Future<Result<void, RequestResetPassError>> requestResetPass(
    RequestResetPassCredentials credentials,
  );
  Future<Result<void, ResetPassError>> resetPass(ResetPassData data);
}
