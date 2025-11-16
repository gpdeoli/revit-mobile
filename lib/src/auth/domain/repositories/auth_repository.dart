import 'package:revit_mobile/src/auth/domain/models/errors/login_errors.dart';
import 'package:revit_mobile/src/auth/domain/models/errors/sign_up_errors.dart';
import 'package:revit_mobile/src/auth/domain/models/sign_up_data.dart';
import 'package:revit_mobile/src/auth/domain/models/user_credentials.dart';
import 'package:revit_mobile/src/utils/result.dart';

abstract class IAuthRepository {
  const IAuthRepository();

  Future<Result<void, LoginErrors>> login(UserCredentials credentials);
  Future<Result<void, SignUpError>> signUp(SignUpData data);
}
