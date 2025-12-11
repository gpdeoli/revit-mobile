import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/providers.dart';
import 'package:revit_mobile/src/auth/data/datasources/auth_service.dart';
import 'package:revit_mobile/src/auth/data/repositories/remote_auth_repository.dart';
import 'package:revit_mobile/src/auth/domain/repositories/auth_repository.dart';
import 'package:revit_mobile/src/auth/presentation/forgot_password/forgot_password_state.dart';
import 'package:revit_mobile/src/auth/presentation/forgot_password/forgot_password_viewmodel.dart';
import 'package:revit_mobile/src/auth/presentation/login/login_state.dart';
import 'package:revit_mobile/src/auth/presentation/login/login_viewmodel.dart';
import 'package:revit_mobile/src/auth/presentation/register/birthdate/register_birthdate_state.dart';
import 'package:revit_mobile/src/auth/presentation/register/birthdate/register_birthdate_viewmodel.dart';
import 'package:revit_mobile/src/auth/presentation/register/email/register_email_state.dart';
import 'package:revit_mobile/src/auth/presentation/register/email/register_email_viewmodel.dart';
import 'package:revit_mobile/src/auth/presentation/register/name/register_name_viewmodel.dart';
import 'package:revit_mobile/src/auth/presentation/register/nickname/register_nickname_state.dart';
import 'package:revit_mobile/src/auth/presentation/register/nickname/register_nickname_viewmodel.dart';
import 'package:revit_mobile/src/auth/presentation/register/password/register_password_viewmodel.dart';
import 'package:revit_mobile/src/auth/presentation/register/password/register_password_state.dart';
import 'package:revit_mobile/src/auth/presentation/register/register_state.dart';

final authServiceProvider = Provider<AuthService>(
  (ref) => AuthService(ref.read(apiClientProvider)),
);

final authRepositoryProvider = Provider<IAuthRepository>(
  (ref) => RemoAuthRepository(
    ref.read(authServiceProvider),
    ref.read(secureStorageProvider),
  ),
);

final loginViewModelProvider =
    NotifierProvider.autoDispose<LoginViewModel, LoginState>(
      LoginViewModel.new,
    );

final forgotPasswordViewModelProvider =
    NotifierProvider.autoDispose<ForgotPasswordViewModel, ForgotPasswordState>(
      ForgotPasswordViewModel.new,
    );

final registerStateProvider = Provider<RegisterState>((_) => RegisterState());
final registerNameVMProvider =
    NotifierProvider.autoDispose<RegisterNameViewModel, String?>(
      RegisterNameViewModel.new,
    );
final registerNicknameVMProvider =
    NotifierProvider.autoDispose<
      RegisterNicknameViewModel,
      RegisterNicknameState
    >(RegisterNicknameViewModel.new);
final registerEmailVMProvider =
    NotifierProvider.autoDispose<RegisterEmailViewmodel, RegisterEmailState>(
      RegisterEmailViewmodel.new,
    );
final registerBirthdateVMProvider =
    NotifierProvider.autoDispose<
      RegisterBirthdateViewModel,
      RegisterBirthdateState
    >(RegisterBirthdateViewModel.new);
final registerPasswordVMProvider =
    NotifierProvider.autoDispose<
      RegisterPasswordViewModel,
      RegisterPasswordState
    >(RegisterPasswordViewModel.new);
