import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/auth_providers.dart';
import 'package:revit_mobile/app/di/providers.dart';
import 'package:revit_mobile/src/auth/data/datasources/auth_service.dart';
import 'package:revit_mobile/src/maps/data/datasources/directions_service.dart';
import 'package:revit_mobile/src/maps/data/datasources/geocoding_service.dart';
import 'package:revit_mobile/src/maps/data/datasources/route_invite_service.dart';
import 'package:revit_mobile/src/maps/data/datasources/websocket_service.dart';
import 'package:revit_mobile/src/maps/data/repositories/remote_map_repository.dart';
import 'package:revit_mobile/src/maps/data/repositories/remote_route_invite_repository.dart';
import 'package:revit_mobile/src/maps/data/repositories/remote_websocket_repository.dart';
import 'package:revit_mobile/src/maps/domain/repositories/map_repository.dart';
import 'package:revit_mobile/src/maps/domain/repositories/route_invite_repository.dart';
import 'package:revit_mobile/src/maps/domain/repositories/websocket_repository.dart';
import 'package:revit_mobile/src/maps/presentation/maps_state.dart';
import 'package:revit_mobile/src/maps/presentation/maps_viewmodel.dart';
import 'package:revit_mobile/src/route/presentation/route_invite/route_invite_state.dart';
import 'package:revit_mobile/src/route/presentation/route_invite/route_invite_viewmodel.dart';
import 'package:revit_mobile/src/shared/datasource/secure_storage.dart';

final _mapboxDioProvider = Provider<Dio>(
  (ref) => Dio(
    BaseOptions(
      baseUrl: const String.fromEnvironment("MAPBOX_BASE_URL"),
      connectTimeout: const Duration(
        seconds: int.fromEnvironment("API_CONNECT_TIMEOUT", defaultValue: 7),
      ),
    ),
  ),
);

final _geocodingServiceProvider = Provider<GeocodingService>(
  (ref) => GeocodingService(
    dio: ref.read(_mapboxDioProvider),
    accessToken: const String.fromEnvironment("MAPS_ACCESS_TOKEN"),
  ),
);

final _directionsServiceProvider = Provider<DirectionsService>(
  (ref) => DirectionsService(
    dio: ref.read(_mapboxDioProvider),
    accessToken: const String.fromEnvironment("MAPS_ACCESS_TOKEN"),
  ),
);

final mapsRepositoryProvider = Provider<MapRepository>(
  (ref) => RemoteMapRepository(
    ref.read<GeocodingService>(_geocodingServiceProvider),
    ref.read<DirectionsService>(_directionsServiceProvider),
  ),
);

final _webSocketServiceProvider = Provider<WebSocketService>(
  (ref) => WebSocketService(
    ref.read<SecureStorage>(secureStorageProvider),
    ref.read<AuthService>(authServiceProvider),
    const String.fromEnvironment("SERVER_HOST"),
  ),
);

final webSocketRepositoryProvider = Provider<WebSocketRepository>(
  (ref) => RemoteWebSocketRepository(ref.read(_webSocketServiceProvider)),
);

final mapVMProvider = NotifierProvider.autoDispose<MapsViewModel, MapState>(
  MapsViewModel.new,
);

final _routeInviteServiceProvider = Provider<RouteInviteService>(
  (ref) => RouteInviteService(ref.read(apiClientProvider)),
);

final routeInviteRepositoryProvider = Provider<RouteInviteRepository>(
  (ref) => RemoteRouteInviteRepository(ref.read(_routeInviteServiceProvider)),
);

final routeInviteVMProvider = NotifierProvider.autoDispose
    .family<RouteInviteViewModel, RouteInviteState, RouteInviteCoordinates>(
      RouteInviteViewModel.new,
    );

class RouteInviteCoordinates {
  final double lat;
  final double long;

  const RouteInviteCoordinates({required this.lat, required this.long});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RouteInviteCoordinates &&
          runtimeType == other.runtimeType &&
          lat == other.lat &&
          long == other.long;

  @override
  int get hashCode => lat.hashCode ^ long.hashCode;
}
