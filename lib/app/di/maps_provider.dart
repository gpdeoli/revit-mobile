import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/providers.dart';
import 'package:revit_mobile/src/maps/data/datasources/directions_service.dart';
import 'package:revit_mobile/src/maps/data/datasources/geocoding_service.dart';
import 'package:revit_mobile/src/maps/data/datasources/websocket_service.dart';
import 'package:revit_mobile/src/maps/data/repositories/remote_map_repository.dart';
import 'package:revit_mobile/src/maps/data/repositories/remote_websocket_repository.dart';
import 'package:revit_mobile/src/maps/domain/repositories/map_repository.dart';
import 'package:revit_mobile/src/maps/domain/repositories/websocket_repository.dart';
import 'package:revit_mobile/src/maps/presentation/maps_state.dart';
import 'package:revit_mobile/src/maps/presentation/maps_viewmodel.dart';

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
    ref.read(_geocodingServiceProvider),
    ref.read(_directionsServiceProvider),
  ),
);

final _webSocketServiceProvider = Provider<WebSocketService>(
  (ref) => WebSocketService(ref.read(secureStorageProvider)),
);

final webSocketRepositoryProvider = Provider<WebSocketRepository>(
  (ref) => RemoteWebSocketRepository(ref.read(_webSocketServiceProvider)),
);

final mapVMProvider = NotifierProvider<MapsViewModel, MapState>(
  MapsViewModel.new,
);
