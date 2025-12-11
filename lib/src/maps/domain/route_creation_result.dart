import 'package:revit_mobile/src/maps/domain/route_path.dart';

class RouteCreationResult {
  final RoutePath routePath;
  final int routeId;
  final bool isGuest;

  RouteCreationResult({
    required this.routePath,
    required this.routeId,
    this.isGuest = false,
  });
}

