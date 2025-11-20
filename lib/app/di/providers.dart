import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/router/router.dart';
import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/infrastructure/network/dio_api_client.dart';
import 'package:revit_mobile/src/auth/data/datasources/auth_service.dart';
import 'package:revit_mobile/src/auth/data/repositories/remote_auth_repository.dart';
import 'package:revit_mobile/src/auth/domain/repositories/auth_repository.dart';
import 'package:revit_mobile/src/auth/presentation/login/login_state.dart';
import 'package:revit_mobile/src/auth/presentation/login/login_viewmodel.dart';
import 'package:revit_mobile/src/core/datasource/secure_storage.dart';

final goRouterProvider = Provider<GoRouter>((ref) => AppRouter.router);

final _dioProvider = Provider<Dio>(
  (ref) =>
      Dio(BaseOptions(baseUrl: const String.fromEnvironment("SERVER_HOST"))),
);
final _apiClientProvider = Provider<ApiClient>(
  (ref) => DioApiClient(ref.read(_dioProvider)),
);

final _authServiceProvider = Provider<AuthService>(
  (ref) => AuthService(ref.read(_apiClientProvider)),
);

final _fssProvider = Provider<FlutterSecureStorage>(
  (ref) => FlutterSecureStorage(),
);
final _secureStorageProvider = Provider<SecureStorage>(
  (ref) => SecureStorage(ref.read(_fssProvider)),
);

final authRepositoryProvider = Provider<IAuthRepository>(
  (ref) => RemoAuthRepository(
    ref.read(_authServiceProvider),
    ref.read(_secureStorageProvider),
  ),
);

final loginViewModelProvider =
    NotifierProvider.autoDispose<LoginViewModel, LoginState>(
      LoginViewModel.new,
    );
