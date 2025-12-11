import 'package:revit_mobile/src/maps/domain/route_path.dart';

class RoutePreviewState {
  final RoutePath? routePath;
  final int? routeId;
  final bool isLoading;
  final String? errorMessage;
  final bool isRouteActive;
  final bool isGuest;

  RoutePreviewState({
    this.routePath,
    this.routeId,
    this.isLoading = false,
    this.errorMessage,
    this.isRouteActive = false,
    this.isGuest = false,
  });

  RoutePreviewState copyWith({
    RoutePath? routePath,
    int? routeId,
    bool? isLoading,
    String? errorMessage,
    bool? isRouteActive,
    bool? isGuest,
  }) {
    return RoutePreviewState(
      routePath: routePath ?? this.routePath,
      routeId: routeId ?? this.routeId,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      isRouteActive: isRouteActive ?? this.isRouteActive,
      isGuest: isGuest ?? this.isGuest,
    );
  }
}
