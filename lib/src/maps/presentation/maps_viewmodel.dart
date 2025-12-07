import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/maps_provider.dart';
import 'package:revit_mobile/src/maps/domain/place.dart';
import 'package:revit_mobile/src/maps/domain/repositories/map_repository.dart';
import 'package:revit_mobile/src/maps/domain/repositories/websocket_repository.dart';
import 'package:revit_mobile/src/maps/domain/user_location.dart';
import 'package:revit_mobile/src/maps/presentation/maps_state.dart';

class MapsViewModel extends Notifier<MapState> {
  late final MapRepository _mapRepository = ref.read(mapsRepositoryProvider);
  late final WebSocketRepository _webSocketRepository = ref.read(
    webSocketRepositoryProvider,
  );
  Timer? _debounceTimer;
  StreamSubscription<UserLocation>? _userMovedSubscription;
  Timer? _cleanupTimer;

  @override
  MapState build() {
    ref.onDispose(() {
      _userMovedSubscription?.cancel();
      _cleanupTimer?.cancel();
      _debounceTimer?.cancel();
      _webSocketRepository.disconnect();
    });

    _initializeWebSocket();
    _startCleanupTimer();
    return MapState.initial();
  }

  Future<void> _initializeWebSocket() async {
    try {
      await _webSocketRepository.connect();
      _listenToUserMoved();
      if (state.errorWebSocketConnection != null) {
        state = state.copyWith(errorWebSocketConnection: null);
      }
    } catch (e) {
      print(e);
      state = state.copyWith(
        errorWebSocketConnection: 'Falha na conexão com o servidor',
      );
    }
  }

  void _listenToUserMoved() {
    _userMovedSubscription?.cancel();
    _userMovedSubscription = _webSocketRepository.userMovedStream.listen(
      (userLocation) {
        final updatedUsers = Map<int, UserLocation>.from(state.nearbyUsers);
        updatedUsers[userLocation.userId] = userLocation;
        state = state.copyWith(nearbyUsers: updatedUsers);
      },
      onError: (error) {
        state = state.copyWith(
          errorWebSocketConnection: 'Falha na conexão com o servidor',
        );
      },
    );
  }

  void _startCleanupTimer() {
    _cleanupTimer?.cancel();
    _cleanupTimer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => _removeStaleUsers(),
    );
  }

  void _removeStaleUsers() {
    final now = DateTime.now();
    final updatedUsers = Map<int, UserLocation>.from(state.nearbyUsers);
    final usersToRemove = <int>[];

    for (final entry in updatedUsers.entries) {
      final timeDiff = now.difference(entry.value.timestamp);
      if (timeDiff.inMinutes >= 5) {
        usersToRemove.add(entry.key);
      }
    }

    for (final userId in usersToRemove) {
      updatedUsers.remove(userId);
    }

    if (usersToRemove.isNotEmpty) {
      state = state.copyWith(nearbyUsers: updatedUsers);
    }
  }

  Future<void> sendUserLocationIfNeeded(double lat, double lng) async {
    await _sendUserLocation(lat, lng);
  }

  Future<void> _sendUserLocation(double lat, double lng) async {
    if (!_webSocketRepository.isConnected) {
      try {
        await _webSocketRepository.connect();
        _listenToUserMoved();
        if (state.errorWebSocketConnection != null) {
          state = state.copyWith(errorWebSocketConnection: null);
        }
      } catch (e) {
        state = state.copyWith(
          errorWebSocketConnection: 'Falha na conexão com o servidor',
        );
        return;
      }
    }

    try {
      await _webSocketRepository.sendUserLocation(lat, lng);
    } catch (e) {
      state = state.copyWith(
        errorWebSocketConnection: 'Falha na conexão com o servidor',
      );
    }
  }

  Future<void> searchPlaces(String query) async {
    if (query.isEmpty) {
      state = state.copyWith(suggestions: []);
      return;
    }

    _debounceTimer?.cancel();
    _debounceTimer = Timer(
      const Duration(milliseconds: 600),
      () async => await _requestPlaces(query),
    );
  }

  Future<void> _requestPlaces(String query) async {
    final result = await _mapRepository.searchPlaces(query);
    result.when(
      success: (places) => state = state.copyWith(suggestions: places),
      failure: (failure) => state = state.copyWith(
        errorSearchingPlaces:
            "Ocorreu um erro ao procurar pelo endereço. Tente novamente mais tarde",
      ),
    );
  }

  Future<void> selectPlace(Place place) async {
    state = state.copyWith(selectedPlace: place);
  }

  Future<void> drawRoute(Place from, Place to) async {
    state = state.copyWith(isLoadingRoute: true);

    final result = await _mapRepository.getRoute(from, to);
    state = state.copyWith(isLoadingRoute: false);

    result.when(
      success: (routePath) => state = state.copyWith(currentRoute: routePath),
      failure: (error) {
        String errorMessage;
        if (error != null) {
          errorMessage =
              "Nenhuma rota encontrada entre os pontos selecionados.";
        } else {
          errorMessage =
              "Ocorreu um erro ao obter a rota. Tente novamente mais tarde.";
        }
        state = state.copyWith(errorGettingRoute: errorMessage);
      },
    );
  }

  void setPlaceQuery(String query) {
    state = state.copyWith(placeQuery: query);
  }

  void setFollowUser(bool follow) {
    state = state.copyWith(followUser: follow);
  }

  void setIgnoreCameraMove(bool ignore) {
    state = state.copyWith(ignoreCameraMove: ignore);
  }
}
