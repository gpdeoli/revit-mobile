import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/maps_provider.dart';
import 'package:revit_mobile/src/maps/domain/repositories/websocket_repository.dart';
import 'package:revit_mobile/src/maps/domain/route_path.dart';
import 'package:revit_mobile/src/route/presentation/route_preview/route_preview_state.dart';

class RoutePreviewViewModel extends Notifier<RoutePreviewState> {
  late final WebSocketRepository _webSocketRepository = ref.read(
    webSocketRepositoryProvider,
  );

  @override
  RoutePreviewState build() {
    return RoutePreviewState();
  }

  void initialize(RoutePath routePath, int routeId, bool isGuest) {
    state = RoutePreviewState(
      routePath: routePath,
      routeId: routeId,
      isLoading: false,
      isGuest: isGuest,
    );
  }

  Future<void> startRoute() async {
    if (state.routeId == null) return;

    await _webSocketRepository.sendStartRoute(state.routeId!);
    state = state.copyWith(isRouteActive: true);
  }

  void startRouteAsGuest() {
    state = state.copyWith(isRouteActive: true);
  }

  Future<void> leaveRoute(double lat, double lng) async {
    await _webSocketRepository.sendLeaveRoute(lat, lng);
    state = state.copyWith(isRouteActive: false);
  }

  Future<void> finishRoute(double lat, double lng) async {
    await _webSocketRepository.sendParticipantFinishRoute(lat, lng);
    state = state.copyWith(isRouteActive: false);
  }

  void sendUserLocationIfNeeded(double lat, double lng) {
    if (_webSocketRepository.isConnected) {
      _webSocketRepository.sendUserLocation(lat, lng);
    }
  }
}
