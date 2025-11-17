import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/router/router.dart';
import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/infrastructure/network/dio_api_client.dart';
import 'package:revit_mobile/src/auth/data/datasources/auth_service.dart';
import 'package:revit_mobile/src/auth/data/repositories/remote_auth_repository.dart';
import 'package:revit_mobile/src/auth/domain/repositories/auth_repository.dart';
import 'package:revit_mobile/src/core/datasource/secure_storage.dart';

final di = GetIt.instance;

void setupServices() {
  di.registerSingleton<GoRouter>(AppRouter.router);
  di.registerSingleton<Dio>(
    Dio(BaseOptions(baseUrl: const String.fromEnvironment('SERVER_HOST'))),
  );
  di.registerLazySingleton<ApiClient>(() => DioApiClient(di.get<Dio>()));
  di.registerLazySingleton(() => AuthService(di.get<ApiClient>()));

  di.registerSingleton<FlutterSecureStorage>(FlutterSecureStorage());
  di.registerLazySingleton(() => SecureStorage(di.get<FlutterSecureStorage>()));

  di.registerLazySingleton<IAuthRepository>(
    () => RemoAuthRepository(di.get<AuthService>(), di.get<SecureStorage>()),
  );
}
