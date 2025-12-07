import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/maps_provider.dart';
import 'package:revit_mobile/src/maps/domain/place.dart';
import 'package:revit_mobile/src/maps/domain/repositories/map_repository.dart';
import 'package:revit_mobile/src/maps/presentation/maps_state.dart';

class MapsViewModel extends Notifier<MapState> {
  late final MapRepository _mapRepository = ref.read(mapsRepositoryProvider);
  Timer? _debounceTimer;

  @override
  MapState build() {
    return MapState.initial();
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
