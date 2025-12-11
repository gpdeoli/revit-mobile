import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/maps_provider.dart';
import 'package:revit_mobile/app/di/route_providers.dart';
import 'package:revit_mobile/src/maps/domain/inputs/route_invite_filters.dart';
import 'package:revit_mobile/src/maps/domain/place.dart';
import 'package:revit_mobile/src/maps/domain/repositories/map_repository.dart';
import 'package:revit_mobile/src/maps/domain/repositories/websocket_repository.dart';
import 'package:revit_mobile/src/maps/domain/route_creation_result.dart';
import 'package:revit_mobile/src/maps/domain/route_invite.dart';
import 'package:revit_mobile/src/maps/domain/route_path.dart';
import 'package:revit_mobile/src/maps/domain/user_location.dart';
import 'package:revit_mobile/src/maps/presentation/maps_state.dart';
import 'package:revit_mobile/src/route/domain/errors/create_route_error.dart';
import 'package:revit_mobile/src/route/domain/inputs/create_route_data.dart';
import 'package:revit_mobile/src/route/domain/repositories/route_repository.dart';
import 'package:revit_mobile/src/utils/result.dart';

class MapsViewModel extends Notifier<MapState> {
  late final MapRepository _mapRepository = ref.read(mapsRepositoryProvider);
  late final WebSocketRepository _webSocketRepository = ref.read(
    webSocketRepositoryProvider,
  );
  late final RouteRepository _routeRepository = ref.read(
    routeRepositoryProvider,
  );
  Timer? _debounceTimer;
  StreamSubscription<UserLocation>? _userMovedSubscription;
  StreamSubscription<RouteInvite>? _routeInviteSubscription;
  Timer? _cleanupTimer;

  @override
  MapState build() {
    ref.onDispose(() {
      _userMovedSubscription?.cancel();
      _routeInviteSubscription?.cancel();
      _cleanupTimer?.cancel();
      _debounceTimer?.cancel();
    });

    _initializeWebSocket();
    _startCleanupTimer();
    return MapState.initial();
  }

  Future<void> _initializeWebSocket() async {
    try {
      await _webSocketRepository.connect();
      _listenToUserMoved();
      _listenToRouteInvite();
      if (state.errorWebSocketConnection != null) {
        state = state.copyWith(errorWebSocketConnection: null);
      }
    } catch (e) {
      print("error on initializeWebSocket: $e");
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

  void _listenToRouteInvite() {
    _routeInviteSubscription?.cancel();
    _routeInviteSubscription = _webSocketRepository.routeInviteStream.listen(
      (routeInvite) {
        state = state.copyWith(currentRouteInvite: routeInvite);
      },
      onError: (error) {
        print("error on routeInvite stream: $error");
      },
    );
  }

  void clearRouteInvite() {
    if (!ref.mounted) return;
    state = state.copyWith(currentRouteInvite: null);
  }

  void _startCleanupTimer() {
    _cleanupTimer?.cancel();
    _cleanupTimer = Timer.periodic(
      const Duration(seconds: 60),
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

  void sendUserLocationIfNeeded(double lat, double lng) {
    _sendUserLocation(lat, lng);
  }

  void _sendUserLocation(double lat, double lng) {
    if (!_webSocketRepository.isConnected) {
      state = state.copyWith(
        errorWebSocketConnection: 'Conexão não estabelecida com o servidor',
      );
    }
    _webSocketRepository.sendUserLocation(lat, lng);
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

  Future<void> loadRouteInviteUsers(double lat, double long) async {
    if (!ref.mounted) return;
    state = state.copyWith(
      isLoadingRouteInviteUsers: true,
      hasMoreRouteInviteUsers: true,
      selectedRouteInviteUserIds: {},
    );

    final filters = RouteInviteFilters(
      lat: lat,
      long: long,
      page: 1,
      limit: 10,
    );

    final result = await _routeRepository.fetchInviteUsers(filters);
    if (!ref.mounted) return;

    result.when(
      success: (users) {
        if (!ref.mounted) return;
        state = state.copyWith(
          routeInviteUsers: users,
          routeInviteFilters: filters,
          isLoadingRouteInviteUsers: false,
          hasMoreRouteInviteUsers: users.length >= 10,
        );
      },
      failure: (_) {
        if (!ref.mounted) return;
        state = state.copyWith(
          isLoadingRouteInviteUsers: false,
          hasMoreRouteInviteUsers: false,
        );
      },
    );
  }

  Future<void> loadMoreRouteInviteUsers() async {
    if (!ref.mounted) return;
    if (state.isLoadingMoreRouteInviteUsers || !state.hasMoreRouteInviteUsers) {
      return;
    }

    state = state.copyWith(isLoadingMoreRouteInviteUsers: true);

    final filters = state.routeInviteFilters.copyWith(
      page: state.routeInviteFilters.page + 1,
    );
    final result = await _routeRepository.fetchInviteUsers(filters);
    if (!ref.mounted) return;

    result.when(
      success: (users) {
        if (!ref.mounted) return;
        if (users.isEmpty) {
          state = state.copyWith(
            isLoadingMoreRouteInviteUsers: false,
            hasMoreRouteInviteUsers: false,
          );
        } else {
          state = state.copyWith(
            routeInviteUsers: [...state.routeInviteUsers, ...users],
            routeInviteFilters: filters,
            isLoadingMoreRouteInviteUsers: false,
            hasMoreRouteInviteUsers: users.length >= 10,
          );
        }
      },
      failure: (_) {
        if (!ref.mounted) return;
        state = state.copyWith(
          isLoadingMoreRouteInviteUsers: false,
          hasMoreRouteInviteUsers: false,
        );
      },
    );
  }

  void toggleRouteInviteUserSelection(int userId) {
    if (!ref.mounted) return;
    final newSelection = Set<int>.from(state.selectedRouteInviteUserIds);
    if (newSelection.contains(userId)) {
      newSelection.remove(userId);
    } else {
      newSelection.add(userId);
    }
    state = state.copyWith(selectedRouteInviteUserIds: newSelection);
  }

  void clearRouteInviteUsers() {
    if (!ref.mounted) return;
    state = state.copyWith(
      routeInviteUsers: [],
      routeInviteFilters: const RouteInviteFilters(),
      isLoadingRouteInviteUsers: false,
      isLoadingMoreRouteInviteUsers: false,
      hasMoreRouteInviteUsers: true,
      selectedRouteInviteUserIds: {},
      routeInviteFriends: [],
      isLoadingRouteInviteFriends: false,
      selectedRouteInviteFriendIds: {},
    );
  }

  Future<void> loadRouteInviteFriends() async {
    if (!ref.mounted) return;
    state = state.copyWith(
      isLoadingRouteInviteFriends: true,
      selectedRouteInviteFriendIds: {},
    );

    final result = await _routeRepository.fetchFriends();
    if (!ref.mounted) return;

    result.when(
      success: (friends) {
        if (!ref.mounted) return;
        state = state.copyWith(
          routeInviteFriends: friends,
          isLoadingRouteInviteFriends: false,
        );
      },
      failure: (_) {
        if (!ref.mounted) return;
        state = state.copyWith(isLoadingRouteInviteFriends: false);
      },
    );
  }

  void toggleRouteInviteFriendSelection(int friendId) {
    if (!ref.mounted) return;
    final newSelection = Set<int>.from(state.selectedRouteInviteFriendIds);
    if (newSelection.contains(friendId)) {
      newSelection.remove(friendId);
    } else {
      newSelection.add(friendId);
    }
    state = state.copyWith(selectedRouteInviteFriendIds: newSelection);
  }

  Future<Result<RouteCreationResult, String>> createRoute(
    Place origin,
    Place destination,
  ) async {
    if (!ref.mounted) {
      return Result.failure('Operação cancelada');
    }

    state = state.copyWith(isLoadingRoute: true, errorGettingRoute: null);

    // First, get the route from DirectionsService
    final routeResult = await _mapRepository.getRoute(origin, destination);
    if (!ref.mounted) {
      return Result.failure('Operação cancelada');
    }

    RoutePath? routePath;
    String? routeError;

    routeResult.when(
      success: (path) => routePath = path,
      failure: (error) {
        if (error != null) {
          routeError = 'Nenhuma rota encontrada entre os pontos selecionados.';
        } else {
          routeError =
              'Ocorreu um erro ao obter a rota. Tente novamente mais tarde.';
        }
      },
    );

    if (routeError != null) {
      state = state.copyWith(
        isLoadingRoute: false,
        errorGettingRoute: routeError,
      );
      return Result.failure(routeError!);
    }

    if (routePath == null) {
      state = state.copyWith(isLoadingRoute: false);
      return Result.failure('Erro ao obter rota');
    }

    // Then, create the route in the backend
    final createData = CreateRouteData(
      startLat: origin.latitude,
      startLong: origin.longitude,
      destinationLat: destination.latitude,
      destinationLong: destination.longitude,
    );

    final createResult = await _routeRepository.createRoute(createData);
    if (!ref.mounted) {
      return Result.failure('Operação cancelada');
    }

    state = state.copyWith(isLoadingRoute: false);

    int? routeId;
    String? createError;

    createResult.when(
      success: (response) => routeId = response.routeId,
      failure: (error) {
        switch (error) {
          case CreateRouteError.serverError:
            createError =
                'Erro ao conectar ao servidor. Tente novamente mais tarde.';
            break;
          case CreateRouteError.unknown:
            createError =
                'Ocorreu um erro inesperado. Tente novamente mais tarde.';
            break;
        }
        state = state.copyWith(errorGettingRoute: createError);
      },
    );

    if (createError != null) {
      return Result.failure(createError!);
    }

    if (routeId == null) {
      return Result.failure('Erro ao obter ID da rota');
    }

    return Result.success(
      RouteCreationResult(routePath: routePath!, routeId: routeId!),
    );
  }

  Future<Result<RouteCreationResult, String>> acceptRouteInvite(
    double userLat,
    double userLong,
  ) async {
    final routeInvite = state.currentRouteInvite;
    if (routeInvite == null) {
      return Result.failure('Convite não encontrado');
    }

    state = state.copyWith(isLoadingRoute: true);

    // Criar Place para origem (localização do usuário)
    final origin = Place(
      id: 'current_location',
      name: 'Localização Atual',
      fullAddress: 'Sua localização atual',
      latitude: userLat,
      longitude: userLong,
    );

    // Criar Place para destino
    final destination = Place(
      id: 'invite_destination',
      name: 'Destino',
      fullAddress: 'Destino da rota',
      latitude: routeInvite.destination.lat,
      longitude: routeInvite.destination.long,
    );

    // Obter rota do Mapbox
    final routeResult = await _mapRepository.getRoute(origin, destination);
    if (!ref.mounted) {
      return Result.failure('Operação cancelada');
    }

    RoutePath? routePath;
    routeResult.when(
      success: (path) => routePath = path,
      failure: (_) {
        state = state.copyWith(isLoadingRoute: false);
        return;
      },
    );

    if (routePath == null) {
      state = state.copyWith(isLoadingRoute: false);
      return Result.failure('Erro ao obter rota');
    }

    // Criar rota no backend
    final createData = CreateRouteData(
      startLat: userLat,
      startLong: userLong,
      destinationLat: routeInvite.destination.lat,
      destinationLong: routeInvite.destination.long,
    );

    final createResult = await _routeRepository.createRoute(createData);
    if (!ref.mounted) {
      return Result.failure('Operação cancelada');
    }

    state = state.copyWith(isLoadingRoute: false);

    int? routeId;
    String? createError;

    createResult.when(
      success: (response) => routeId = response.routeId,
      failure: (error) {
        switch (error) {
          case CreateRouteError.serverError:
            createError =
                'Erro ao conectar ao servidor. Tente novamente mais tarde.';
            break;
          case CreateRouteError.unknown:
            createError =
                'Ocorreu um erro inesperado. Tente novamente mais tarde.';
            break;
        }
        state = state.copyWith(errorGettingRoute: createError);
      },
    );

    if (createError != null) {
      return Result.failure(createError!);
    }

    if (routeId == null) {
      return Result.failure('Erro ao obter ID da rota');
    }

    // Limpar convite
    state = state.copyWith(currentRouteInvite: null);

    return Result.success(
      RouteCreationResult(
        routePath: routePath!,
        routeId: routeId!,
        isGuest: true,
      ),
    );
  }
}
