import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/router/router.dart';
import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/infrastructure/network/auth_interceptor.dart';
import 'package:revit_mobile/infrastructure/network/dio_api_client.dart';
import 'package:revit_mobile/src/city/data/datasource/city_service.dart';
import 'package:revit_mobile/src/city/data/repositories/remote_city_repository.dart';
import 'package:revit_mobile/src/city/domain/repositories/city_repository.dart';
import 'package:revit_mobile/src/shared/datasource/s3_service.dart';
import 'package:revit_mobile/src/shared/datasource/secure_storage.dart';

final routerProvider = Provider<GoRouter>((ref) => AppRouter.router);

final _dioProvider = Provider<Dio>(
  (ref) => Dio(
    BaseOptions(
      baseUrl: const String.fromEnvironment("SERVER_HOST"),
      connectTimeout: Duration(
        seconds: const int.fromEnvironment("API_CONNECT_TIMEOUT"),
      ),
    ),
  ),
);

final _authInterceptorProvider = Provider<AuthInterceptor>(
  (ref) =>
      AuthInterceptor(ref.read(secureStorageProvider), ref.read(_dioProvider)),
);

final apiClientProvider = Provider<ApiClient>(
  (ref) => DioApiClient(
    ref.read(_dioProvider),
    authInterceptor: ref.read(_authInterceptorProvider),
  ),
);

final _fssProvider = Provider<FlutterSecureStorage>(
  (ref) => FlutterSecureStorage(),
);
final secureStorageProvider = Provider<SecureStorage>(
  (ref) => SecureStorage(ref.read(_fssProvider)),
);

final cityServiceProvider = Provider<CityService>(
  (ref) => CityService(ref.read(apiClientProvider)),
);
final cityRepositoryProvider = Provider<ICityRepository>(
  (ref) => RemoteCityRepository(ref.read(cityServiceProvider)),
);

final s3ServiceProvider = Provider<S3Service>((ref) => S3Service(Dio()));
